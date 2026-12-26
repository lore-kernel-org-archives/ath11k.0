Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFBC606A31A
	for <ath11k@archiver.kernel.org>; Sat, 26 Dec 2026 16:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=edTl3SYd;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=seagle.sh header.i=@seagle.sh header.a=rsa-sha256 header.s=s1395785 header.b=VGSi5b65
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=78Oy5IltoiryFd6Y4x8C+IQ7aywsfqsgk9bNw7rsa30=; b=edTl3SYdVWckWdssxkjkUp7oGT
	Mzl+EBSdVr7tVwlEh7Z12sGwzlRMgf/xzNbuY4kHKWLFH/Ck8SPcArTOA7g2MkPARiYrMOidwgKeD
	mhvu5aL9EUMLJfAOIzggBGDFmJI3cRSmIdAtKafsScZORq/rQtfHAbTafHpRSIX098jn3AqQV0IXe
	41FXVGoby/xRMKd9B0RDoNZ5QZi1b2yNt/kilm3gZOS7QqNHTS6MZ030VP9Xv0AEeN9Fa5N4ToRkA
	f4tAHIiXt/xD7gerPRSMtn4R5YK3YFqkwRLcbfgMeH8rfdmacL6HOhX2pEKK/MvTdvlA06zq6uZtl
	wqzZcPjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV2O-000000000Qc-1t3B;
	Sat, 26 Dec 2026 16:54:32 +0000
Received: from e3i491.smtp2go.com ([158.120.85.235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV2L-000000000Pk-2K69
	for ath11k@lists.infradead.org;
	Sat, 26 Dec 2026 16:54:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=seagle.sh;
 i=@seagle.sh; q=dns/txt; s=s1395785; t=1798303150; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=78Oy5IltoiryFd6Y4x8C+IQ7aywsfqsgk9bNw7rsa30=;
 b=VGSi5b65okMYXBz8tBWYx0xBiq6jTrcWPNM6RV0FluD7MqgtGcEP5zeTSmbIs3LywT0wR
 OJ1Pe6hDeKVlwB4IAsAUMzaTqR1LMlGnGbHCVei8TEVJ4yArz/EeKCOYlEqqjpE8d0RSCrK
 YbBHvXe9bR/471NXVxva11Cyt8lYJ3GVVTDZhfTZ/N9LjojKxdtGEA9KdPDLiOWnK3MOALo
 X1HVlt9hO+nlQJ3Uep6lo0zzKvBzYXW0UnWpve7ammcusoJ7CX1GiFWQthiSFoPtY/i1qSl
 dNiJaFcAYQg3lbJOze53hsdo5VLr6pJUXd5IG3VNTqU6Vn7REf1Xq1F0aQGA==
Received: from [10.195.252.175] (helo=jmap.seagle.sh)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_SECP384R1__RSA_PSS_RSAE_SHA512__AES_256_GCM:256:SECP384R1)
	(Exim 4.100.3)
	(envelope-from <marc@seagle.sh>)
	id 1xhUnT-FnQW0hPrcdI-1ECv
	for ath11k@lists.infradead.org;
	Sat, 26 Dec 2026 16:39:07 +0000
From: <marc@seagle.sh>
To: <8847444@proton.me>
Cc: <ath11k@lists.infradead.org>, <jjohnson@kernel.org>,
 <linux-wireless@vger.kernel.org>
Subject: Re: [REGRESSION] ath11k: WCN6855 hw2.1 fails to start (-110) with
 linux-firmware 20261224
Message-ID: <my4n94fg.4a2d8c5e-9d2c-4544-ab3b-13b317964966@seagle.sh>
Date: Sat, 26 Dec 2026 16:38:51 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1395785m:1395785arSYWOr:1395785sb3gs2wph9
X-smtpcorp-track: cgvGM06iLHnp.LXowh8MznjYo.CDpq-QnBrT5
X-Bad-Reply: 'Re:' in Subject but no References or In-Reply-To headers
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_085430_213373_F5D05ACB 
X-CRM114-Status: UNSURE (   4.76  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Same problem on a ThinkPad Z13 Gen 1 (21D2CTO1WW, BIOS 1.81), also with
a QCNFA765 (17cb:1103, subsystem 17aa:9309), kernel 7.3.10-6-omarchy.

With linux-firmware-atheros 20261224 it failed on 3 of 3 boots, one of
them after a full power-off. Going back to 20261124 (3.6510.41) fixed it
on the same kernel.

Original report:
https://lore.kernel.org/all/5dB86jzHVaQqwIvjc09ZUpVcHfGi-VhnA3-BG9aVipSRjds=
4HXSgKpXZmQFj2cgkay70XfH8QHRcna6HSrtUjPfMCdjYQjlp-m46RGIP5VA=3D@proton.me/

I'm happy to test a fixed firmware. (Drafted with AI help.)

Regards,
Marc

