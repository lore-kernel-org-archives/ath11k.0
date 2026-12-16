Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45FE2606A31F
	for <ath11k@archiver.kernel.org>; Wed, 16 Dec 2026 10:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cCMY/GKw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=l4J1aG55
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YQ+vRE73VZjFSfb66KtzuTi/jHU7XiLVrvta4pQ2lI0=; b=cCMY/GKws3jlBAnds+vUDxFHK9
	r7dcGVc+1rOqdzwDov0lHMpt0XQveHv3IlElK5UpVMBY+7bYGQ9VZOn7uDWksgza2znQvsyAmb685
	MPNM6JFFbrO3fasw00RmongI5KIDe3p2C5IVm2fmH5TA0kGaZtYX/eNntPQ/ovJvciOJAPucNG7n2
	NsCS06jfd0I+KszXX0MfEVLLSZNFlucRKVvrJ0Ja0u8eBWjWr0F9r8bK4Ab27RRvMVKj+Mhb56RY2
	+EqfauPNm/HYHvTnp44sr8paRn3DTZ6yCzABFvls+FJo0rAd5D97oKQZv8TMJQCR1oWHEx1PgcEM6
	VshZ6cFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmTk-0000000DS9n-1mSR;
	Wed, 16 Dec 2026 10:43:24 +0000
Received: from s3.sipsolutions.net ([2a01:4f8:242:246e::2] helo=sipsolutions.net)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmTg-0000000DS8M-2pd2
	for ath11k@lists.infradead.org;
	Wed, 16 Dec 2026 10:43:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=YQ+vRE73VZjFSfb66KtzuTi/jHU7XiLVrvta4pQ2lI0=;
	t=1797417800; x=1798627400; b=l4J1aG55s22hepLRjQo0Ae8oZsJXdPet6doe/3zSSspaIBE
	3XuTcz7Rz7qbi3A23M/7dZd9z0gLdRk+W7HtKU8jpVw5jW37QBu/sCnPHxlsrZV3udA7/XEIiuAi5
	n0qPxxIOFTIhNPnvS8k0HXOcCHRqo+OK+qB3zz8tHHgH8K/KHFnNu4kwLhAPauK5b6YhOHyq0HARI
	ogpZS3to6cdmzYYL6i/0RJu77GIXq6Qlwft4+1UjqxTcBkmAzp3zXZtxaLAnEkXhtlxrTKK4z6MNt
	YbDaqGooQ1x23xpoOnFAHykIJAMWpozfwgAlu9UtkHiFBNCP6JIoMiXWAYMH6FRA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdmTY-00000001mwG-3LaQ;
	Wed, 16 Dec 2026 11:43:13 +0100
Message-ID: <06f3c89779ba647d1d2f5e7c3a0e0c74b70a884a.camel@sipsolutions.net>
Subject: Re: [PATCH 1/7] wifi: cfg80211: gate DFS multi-channel combinations
 by opt-in
From: Johannes Berg <johannes@sipsolutions.net>
To: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 11:43:09 +0100
In-Reply-To: <20261216052718.796129-2-hangtian.zhu@oss.qualcomm.com>
References: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
	 <20261216052718.796129-2-hangtian.zhu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-malware-bazaar: not-scanned
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_024321_102266_333D2DAF 
X-CRM114-Status: UNSURE (   5.89  )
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-16 at 13:27 +0800, Hangtian Zhu wrote:
> wiphy_verify_iface_combinations() unconditionally rejects combinations
> that advertise radar_detect_widths with num_different_channels > 1,
> even when a driver intentionally supports multi-channel operation
> involving DFS (for example, DFS + non-DFS AP). This blocks
> registration of such valid combinations.
>=20

You make that sound like it should be obviously ("valid combinations")
but I don't think it is.

Cf ETSI EN 301 893 V2.2.1:

4.2.6.2.4 In-service monitoring
4.2.6.2.4.1 Definition
In-service monitoring is the process by which an RLAN device monitors
each operating channel for the presence of
radar signals.
4.2.6.2.4.2 Limits
In-service monitoring shall be used to monitor each operating channel.
In-service monitoring shall start immediately after the RLAN device has
started transmissions on a channel.
During in-service monitoring, the RLAN device shall be capable of
detecting any of the radar test signals that fall
within the ranges given by table D.4 with a level above the radar
detection threshold defined in table D.2.
The RLAN device shall conform to the minimum detection probability
associated with a given radar test signal as
defined in table D.5.

johannes

