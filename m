Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC675606A682
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 10:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vUINKmWr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=o+3lF+dz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YnjIHvptVCBELo4iO3wZ7fSI23ZROPzTneW/lc51vQQ=; b=vUINKmWr1CfmGbtON6RHkooEGa
	lr6olro7Q1BDZfgVglW5XBhJiehDMI3CmoPH1JkrP8o2s+T2pIZkPyUd4YVhcmUNbvJdf+J7Lo2Xw
	EidzJKtCqAgVbp/OC4JPUI3fk2r8nswBfGHGHf8RrR8MFB4Ktrv7la6xZ+4hDBZPhNiR9i1buAXSr
	L2zoVAvE1m0bLm0t6Wfylomar99kAFHBMyvsrup7P/7Z2Y1Do20mibJhwhtH45onVr7lBV71e4PE0
	NhN+jmdFZueNkpK+IzWIoj3aERvLm8gcs/ujPSoXDP40lajm7DauznsROe0QVVEZbniAp13hDK9ud
	lxlOm0jg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7lu-00000001tcg-0SLX;
	Mon, 28 Dec 2026 10:16:06 +0000
Received: from s3.sipsolutions.net ([2a01:4f8:242:246e::2] helo=sipsolutions.net)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7lp-00000001tcH-3Edn
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 10:16:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=YnjIHvptVCBELo4iO3wZ7fSI23ZROPzTneW/lc51vQQ=;
	t=1798452961; x=1799662561; b=o+3lF+dzzjkApSZeWZhmASdeZoCNbKcgSCx9Lu8ImZX2lhi
	axA5QeRqjAX5dNM+QJagCdjFxDQVFJUebjaQbKb4TnegmfWZTwPHh7YeegQNkkY7mXx0eLDZTm8O5
	T0luXwTnSKvfHOIZyV7CflIGx4MKTkzip1/tqVg20kzrrooZpCvDvl/JXBiNL64WWJlcRPsBoF2nb
	I0S6+tQ0qrwxkhxH9TI/cvV8kf/1Digz+yLx7fDAwVd1yFskliJqkNT1N4uy/zk+FtUY+10FsdXKZ
	g0NjeIfflydMrCvmDDZaiEPYXU7oA7HMjZcQTT3ICBIukSdWKd35hNmRUIVq5BVw==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xi7lh-00000009KVU-3paS;
	Mon, 28 Dec 2026 11:15:54 +0100
Message-ID: <24f93fe6bdc50bcdc901afe9f014d6dddad22621.camel@sipsolutions.net>
Subject: Re: [PATCH v2 1/7] wifi: cfg80211: gate DFS multi-channel
 combinations by opt-in
From: Johannes Berg <johannes@sipsolutions.net>
To: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 11:15:52 +0100
In-Reply-To: <20261223070339.2177493-2-hangtian.zhu@oss.qualcomm.com>
References: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
	 <20261223070339.2177493-2-hangtian.zhu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-malware-bazaar: not-scanned
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_021602_115527_0D804931 
X-CRM114-Status: UNSURE (   6.38  )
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

On Wed, 2026-12-23 at 15:03 +0800, Hangtian Zhu wrote:
> wiphy_verify_iface_combinations() unconditionally rejects combinations
> that advertise radar_detect_widths with num_different_channels > 1,
> even when a driver intentionally supports multi-channel operation
> involving DFS (for example, DFS + non-DFS AP).

I don't understand how it *can* support this?

I _think_ you probably want to tell a story here about multi-radio
wiphy, or so, but ... then you need to have that story and also put it
into the code.

johannes

