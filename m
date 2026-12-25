Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E94D606A31A
	for <ath11k@archiver.kernel.org>; Fri, 25 Dec 2026 23:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YZOu81Jz;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=M/rv4WVV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2LhLJRKSSi17Dyb6LLx50SWx+K8EKEXE41F/5ZAptco=; b=YZOu81JzwMEDCDUUCNIzgWD++4
	HPbCyzUrck7g/jN+0HpaV2Z5EHEFy2zFJKDni3lkIY4pes28PHw4xSoJ3TD1lV0kRi427NHwxE1Mj
	Nx5obI+iUG4a11BarQMm9ARUV/E8RI3P+1+NNTYJXYULZrhAE/GyjKvqdVYORbIQS81UjSp8JJa+k
	b5ivsVjxSHIyVcjFzD+6z44L3qPKI+/EeHYAKDunnjD33bNubxIi2qB650Zw22Ds6NO8lNTKbTJct
	/duXx/sOcchy3MOX5h0b4QGOA4S6QH8ud8wsYHUuXJDlnbZ3y0k8krTSQb6jyG/p/rnpRK6uCvivT
	09bGI4jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhEY9-0000000GnjQ-0k4r;
	Fri, 25 Dec 2026 23:18:13 +0000
Received: from mail-244121.protonmail.ch ([109.224.244.121])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhEY6-0000000Gnj3-0lbs
	for ath11k@lists.infradead.org;
	Fri, 25 Dec 2026 23:18:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798240683; x=1798499883;
	bh=2LhLJRKSSi17Dyb6LLx50SWx+K8EKEXE41F/5ZAptco=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=M/rv4WVV1ecP6t8TnG8XzSvSBr/+1sYGXMRk8of+0S13af3bJdvYVuzFKut7HmvgK
	 T4zwI7xDRNvnqz/iiwexeddbzmC/hUQN33jDoPaIKsFp4SwMpY7wXOFtFuADoNYQGo
	 VIEEoQD/OBszAQo77MFODdzQ0RYyD4A2cyGlTWWQHJP74NkeKvG7/oOJdOnRygd4q1
	 FyoW6hV/a3q3exD2/PoPei8JZp9M1ljiuAX+d21kMuk/EfHELF2AzN78+CcFIEEvFR
	 O8g2NxHPOULev4JSNQaYNrR74YnCZfzdreYl4ykBu58ylFDDakgts8hd1HOLAOvAUq
	 xOe/Ejl8rE1Sg==
Date: Fri, 25 Dec 2026 23:17:59 +0000
To: "ath11k@lists.infradead.org" <ath11k@lists.infradead.org>
From: Ariel Palatnik <8847444@proton.me>
Cc: "jjohnson@kernel.org" <jjohnson@kernel.org>, "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: [REGRESSION] ath11k: WCN6855 hw2.1 fails to start (-110) with linux-firmware 20261224
Message-ID: <5dB86jzHVaQqwIvjc09ZUpVcHfGi-VhnA3-BG9aVipSRjds4HXSgKpXZmQFj2cgkay70XfH8QHRcna6HSrtUjPfMCdjYQjlp-m46RGIP5VA=@proton.me>
Feedback-ID: 64863683:user:proton
X-Pm-Message-ID: 001acf03ef493b310c6c59592c0da4be041c3529
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_151810_986314_87F05E9A 
X-CRM114-Status: UNSURE (   4.53  )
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Wi-Fi on my ThinkPad T16 Gen 2 (AMD) stopped working after I updated
linux-firmware from 20261124 to 20261224. There's no wlan0 at all, and
I get this at boot:

mhi mhi0: Requested to power ON
mhi mhi0: Power on setup success
mhi mhi0: Wait for device to enter SBL or Mission mode
ath11k_pci 0000:02:00.0: failed to power up mhi: -110
ath11k_pci 0000:02:00.0: failed to start mhi: -110
ath11k_pci 0000:02:00.0: probe with driver ath11k_pci failed with error -11=
0

Powering off completely with the charger unplugged didn't help. I went
back to the 20261124 Atheros firmware, powered off again, and it works.
Same kernel both times (7.3.11-arch1-2, Arch).

The card is a QCNFA765, 17cb:1103 rev 01, subsystem 17aa:9309, and the
driver calls it wcn6855 hw2.1. This is the firmware that works:

fw_version 0x11088c35 fw_build_timestamp 2024-04-17 08:34 fw_build_id
WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41

I compared the two packages and amss.bin is the only thing that changed
under ath11k/WCN6855, in hw2.0 and hw2.1, and in the nfa765 folder of
each.

Happy to test something if it helps.

Ariel

