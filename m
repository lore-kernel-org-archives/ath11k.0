Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5C0606A31C
	for <ath11k@archiver.kernel.org>; Sun, 29 Nov 2026 22:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2Cgk56DZ;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=YAZrFCOH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:From:To:Date:Reply-To:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=buwD4zoZpG7zTbOtBwUSDAzigDIQopLadJd5X4r6Ogs=; b=2Cgk56DZc4ZiAqpT0CHufb2MB8
	c1n2WWlQzr98PmCMPUvPBbtXDxs7I7M3/zO6Tgpq+HPMcOfk7z3OlGI1OwyNeGZla/ZeWv7k/IJ6S
	LaVpJLC93BqGRX5e5DSXZvMKZa+yavtO6xJj/ALGj4UDQ12HnbCCYcgY0VDRwNALJQNIpGhULHJNj
	KTzvD2vS/F++tSMoXOmH1cX20fvv+exaL2vcrqsgvTmEng3ouX6hf/t1datr5LQTrWXjiV+LcO9jr
	ooa52qNZU6hee9rdn53aB98Lp+7Mp7StTSuCwZ/NS9DlYumpK+TGDda52XjM0XbZjxiOTzSN48Ibi
	+SGZS5hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXmxw-00000002WqN-2trf;
	Sun, 29 Nov 2026 22:01:52 +0000
Received: from mail-4322.protonmail.ch ([185.70.43.22])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXmxt-00000002Wpp-1eKH
	for ath11k@lists.infradead.org;
	Sun, 29 Nov 2026 22:01:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1795989698; x=1796248898;
	bh=buwD4zoZpG7zTbOtBwUSDAzigDIQopLadJd5X4r6Ogs=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=YAZrFCOHaUP9rPNGut7QfuChXUGK6nMzz+2Kel6htbhnEQIgBo8GXBb0jmGyfQtW4
	 a8Xc/9DZV3R04j28UyUmWaFAsT7tNiW3dORqKltWURMxrSxN10L3dPLx5A+5nikVFz
	 PK3lMyXGPmlABuMYpmWB2jJdvek0RCk4iELIkLK41ofln3qppdNU25Kc8RdRWTDx1e
	 cHbqQ7QbMifR+aPbU5mSyD3HW2JrK5xgrnCfuqkOj6Y9TWnsuVMgmz+wPRGvn5tSO6
	 NOepjALPaDFKNwaAagtlBUXSvIwEs/E4Hu1ydqpPWf2rXs7ZDOqptFbbvVVVB6Tfzb
	 1w06aTARPuH8A==
Date: Sun, 29 Nov 2026 22:01:35 +0000
To: ath11k@lists.infradead.org
From: Birk Skyum <birk.skyum@pm.me>
Subject: [board-2.bin request] WCN6855 hw2.1 entries for HP OmniBook X 14, OmniBook 3 14, and ASUS Vivobook X1
Message-ID: <179598969367.76579.6686606963758985258@pm.me>
Feedback-ID: 21326998:user:proton
X-Pm-Message-ID: 823e22c54730c30f3adedf4eacba29493ea4d203
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_140145_618027_1FB6A770 
X-CRM114-Status: UNSURE (   2.29  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi ath11k maintainers,

Linux users on three retail Snapdragon X1 laptops with WCN6855 hw2.1
are hitting missing board data against linux-firmware HEAD (8fe920c9):

1. HP OmniBook X 14 (14-fe0xxx)
   bus=3Dpci,vendor=3D17cb,device=3D1103,subsystem-vendor=3D105b,subsystem-=
device=3De108,qmi-chip-id=3D18,qmi-board-id=3D255

2. HP OmniBook 3 14 (14-hz0xxx)
   bus=3Dpci,vendor=3D17cb,device=3D1103,subsystem-vendor=3D103c,subsystem-=
device=3D8d9a,qmi-chip-id=3D18,qmi-board-id=3D255

3. ASUS Vivobook 14 (X1407QA) / Vivobook S 16 (S3607QA)
   bus=3Dpci,vendor=3D17cb,device=3D1103,subsystem-vendor=3D105b,subsystem-=
device=3De130,qmi-chip-id=3D18,qmi-board-id=3D255

On Windows (qcwlanhsp8380 1.0.4580.1300), the two HP models use the
same bdwlan_wcn685x_2p1_nfa765a.elf family as 105b:e105, and the ASUS
models use per-model bdwlan_wcn685x_2p1_nfa765a_AS_SA_*.elf files.
All three work on Linux when given the existing 105b:e105 or
105b:e0ce records as a local board.bin fallback.

Could these be included in a future WCN6855 board-2.bin update? Happy
to test an updated board-2.bin on affected units.

Best regards,
Birk Skyum


