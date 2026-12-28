Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5489A606A686
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 21:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U11v7Fn+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=fKp13/mL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Jvd4zPsE8+LQBRi9DvW36IeN3/HhWMI4I8cPQpnr3KI=; b=U11v7Fn+egnqp1s5BMJXdJD2fL
	raOCewTHaDmca7hfWA3AWgiyXpvuLGtKC3/6zGSp0dXagllDpx2gAflsNCqD079kBKbwiET5KXMrf
	T22xMrVxTmICt1oa8Sn31IX+Q/urt9j9jtRYcpSZETFm4ZD4EW3h5ae5RFPlcb2Ly7V8v5b4KkG5q
	TEwO9NQXVW3vMKv53JFXRrBtwAP3auVtOVSjKk0S7DKBxZBJFEpDeNKV2S7NpITyyrE31k3Cew6yH
	PNRI5qP4g+X6yMuFtQpvH3Imv3osnmns46PwXXx5TBFE8+PEwkq+f9KURboN9PEGbf2JAyL+Pl+rq
	5luJcE7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiI87-00000002tm5-3G4d;
	Mon, 28 Dec 2026 21:19:43 +0000
Received: from s3.sipsolutions.net ([2a01:4f8:242:246e::2] helo=sipsolutions.net)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiI85-00000002tll-1T4h
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 21:19:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=Jvd4zPsE8+LQBRi9DvW36IeN3/HhWMI4I8cPQpnr3KI=;
	t=1798492781; x=1799702381; b=fKp13/mLIp35j0mPIt2uEbBnAiWLL/LpYG1S7l7EaEK8FdC
	TLc0MZwFWde+VCpSUrLCSCwkyVcPDD4jK3r+DgPohD9IORTrCtzZAdCL8ryGFbSrVqKYZNJYOHC9l
	z3x85mOqP94DZCQ5ouwXJTaTt7XoGJJdfHfElh69OIr7Hq1anRX3RAdCn/ZDt1kiSWLMfax3ZFxTg
	QBf01uks9hEbw/oi1XFo9phCmS4/IzafDjx7mmOIyMDWm4iAlAJoW+zaXZqi20odC+DUUb76NdUd+
	3PDVFKMOHHA3R2u1V0JqCrGGZK/22s1vcqbkq6PkX2AkorvL/3cjYK0MuecV6nKA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiI7z-0000000F55V-198H;
	Mon, 28 Dec 2026 22:19:36 +0100
Message-ID: <f446edf270ffca81de3e4aef0b67e41d327c09a2.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v3 1/3] wifi: mac80211: count the segments
 of a received GSO frame
From: Johannes Berg <johannes@sipsolutions.net>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, Jeff Johnson
	 <jjohnson@kernel.org>, Felix Fietkau <nbd@nbd.name>
Date: Mon, 28 Dec 2026 22:19:33 +0100
In-Reply-To: <20261222192245.297995-2-julius@bairaktaris.de> (sfid-20261222_202253_670002_5BC39BDF)
References: <20261222192245.297995-1-julius@bairaktaris.de>
	 <20261222192245.297995-2-julius@bairaktaris.de>
	 (sfid-20261222_202253_670002_5BC39BDF)
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-malware-bazaar: not-scanned
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_131941_535936_BFAE4246 
X-CRM114-Status: UNSURE (   5.94  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: ath11k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath11k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath11k/>
List-Post: <mailto:ath11k@lists.infradead.org>
List-Help: <mailto:ath11k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath11k>,
 <mailto:ath11k-request@lists.infradead.org?subject=subscribe>
Sender: "ath11k" <ath11k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-22 at 20:22 +0100, Julius Bairaktaris wrote:
> A driver with RX decap offload can merge consecutive TCP segments of a
> station into one GSO frame, as GRO does later in the stack. mac80211
> counts it as one packet and misses the headers of the merged segments,
> so the counters of the station and of the netdev come out too low.
>=20
> Count the segments and their headers.


This whole idea seems questionable, why bother for statistics?

> +/* @extra: bytes of the headers that merging the segments removed */
> +static unsigned int ieee80211_rx_8023_segs(struct sk_buff *skb,
> +					   unsigned int *extra)

Also your LLM got confused about documentation style and you didn't
bother to read it.

pw-bot: cr

