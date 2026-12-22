Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052C7606A33A
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 21:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wHNKkBZ8;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YdB4bvqI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=f18Qr7t7ng6hDdu/o2WVm6A/wukp1vefngQtdbV7PYA=; b=wHNKkBZ84Pdhqe
	NhSzUj0AvVkf3x3HSCFuMP7ZxUISizGy+vPGtuT2xwCWbLLVn5Fk15UG6CBu7vXMWI1eYykQuOaxM
	RViuHeyr/ZHjVk2YxvP+HEDe+fu/KF7jXMKw5NrVWj1KfDPBJepzKSz0Ntj7DZGZliddLRoQSpKZO
	etUg/pOAu6utzvzyPCBe6sRgxf+tBUnGsBSR7MS3tPNlxgil4BsbTyL73EJKU34rFSGZYt5Elyalf
	3FnR4jd38ogJ0LdqirDRSUY/WOiFPLTWqf96FtydLlbMnf97AXQ7MsblHa+M4ebdMt397NcR2rxah
	A89SJ0NrFPd2MSAwn4eQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7pX-0000000BfDe-2er1;
	Tue, 22 Dec 2026 21:55:35 +0000
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7pI-0000000BeuK-0sy8
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 21:55:34 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso1422358a12.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 13:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976518; x=1798581318; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f18Qr7t7ng6hDdu/o2WVm6A/wukp1vefngQtdbV7PYA=;
        b=YdB4bvqItn9MU6X355bkikOnfadVXqMl0fo9w2Ugo9r5euvSFvRYMpb9rB86xlVnaR
         GlMqtsq3/MLpERFVxV/suB+Yqur4C86FQRikJkSLDg/W7H+yamIeLionDfItPKwh9am9
         I8d6Gi1q5QOLXka3WASSazFhcKBHIOIh78BS4LwkeadNdGHJNwRYJehTp8i/sfV4nsk/
         Jn8X8qzADhNxQZnT8EoxErjlMO6tUpOj2lT7OM/mzsrSrhaO9UmSfE6JiFejCmw8GHor
         zJJZIR95D6rlnZkaJe4lPi5bomM/mgnvq5StK1E2HFp8fW1JAgAJ2HnbpRMqNVkdcK04
         0gmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976518; x=1798581318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f18Qr7t7ng6hDdu/o2WVm6A/wukp1vefngQtdbV7PYA=;
        b=RdVsPxWE28EIxYF/6CVkMEzan7C0imGa7WznaAeHWr0SVWMKTZjErI1Z0LL6mK2Gb5
         VLYKWWoaHAZ4/6qDOgxqq8MHHu5dQT06HkYWY61ndYbPqi8Pyss3xM5chSpl+IVtuHsS
         DyVTyunQT+wVx9XJprmNJ9FRRguwHmpAbqqeHcazahhnegt8w/yIy3uEkVQ3kicUP/Vt
         0LEoC+yeSEUv84r2PW6rQ/w+fH3oT5Z8r+QPImT233oDImgQm8C9M8gWWYHaps6wdjuE
         ZSX7dJmX/GrngvbQ6pCX2r/8Og/ySTWYvjLRFuDk3hU9iTTxdCGblGDv08/rhHRQdV3B
         8tAA==
X-Gm-Message-State: AB4q+uFKlhSYFO1qAmFz8L+1id9fK+F7e9t/1O7KTgXcuGOOigYz0A+X
	D/vVKLPOYSUKuJhCIly1N1JUMvwuRlGzbc4NY0FbzAAXzSYsE+kEo9xZniRPfYZRww==
X-Gm-Gg: AZFdTZf9XJTaYWe+bfVnVoi+AKPtNPPvGVbVbJakEI33S51BrlIvoaMbpucS1UkS0id
	zVY5fyaQ+Czz39JSdG9LWQF2jPQtVQsF3hFsJyRO9ui3QGRrSrMo66us+2wKpmfn2CZcLwVVKQr
	2vU7kJP7Yqp5SsMD8fpQuVZstiUfQCWrwWuxcWoCFGeUCdVzRz7dXcfMDBM0DoUndRAJHikiYvP
	u7z0WDgRy98dJh1W+7rh4GUidTn+vH4Hws1k4JZBRnC0p8u9sTerOBclmetttmUpgWa92P8+cGM
	rsoGOLfx65Xj4uyAY6vdkC1e5gqhQPpaDFWLNPiLxY2K0KeYXfAAVQuxfbzKAM9gKixjg+CcIsn
	ynDrS7LvlcwmzyvOvP1QRRoB+pOzFBWYEK+pWbBqDziDPzZNEu3f0ey76lIYhQQn80Xww/lQOWp
	nTtq5yqLQW3aJ8w1xW4d/+v7yY28ym/jA/ugmw/toJgk/23DXdjx4s+K76VyGnts+pDeB0mbGxH
	DV3237SydCld8yu8l5bDQExzHPHvZshixvM9o9PBlUIdaJCx1bkHNhvGGU3xBtsTx1/zhLTgPVp
	Y4oPmF1EEYJfvKCDEZy3kWVkzfuGkx9w7E35bKW3b/XSCYx8mZ9Sjvp5xUVa7m6fQXKvke+e+TS
	4p3yWoDy12FcAJ+PCn5aH/2HPCgCiKEFBiWzCRC3aMcvNE+oG4dip6hfSXqx9WVUhbDuC7yb/v0
	QW/88rKx9EeYFT1M1kKZ9Z5eLU5JP6Kq+D6l01Jr4Yd4cAjatyAr4WYyqw8GdaqAYa8z3vXSLv5
	Qph5Q6KptaaxRlbprRGABHeXhpMlWY23dotbH9qGYK3phcTX1di/oSWznbnTG50yFce/J9YWtj7
	rv9Wf6C9AF4kVzo1KL6eZ8DwO+igbOA=
X-Received: by 2002:a05:6402:2105:b0:6d3:1e46:d8fa with SMTP id 4fb4d7f45d1cf-6d31e46dc12mr1950970a12.13.1797976518636;
        Tue, 22 Dec 2026 13:55:18 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:17 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH ath-next v5 10/15] wifi: ath11k: ahb: configure the IRQs before the firmware is booted
Date: Tue, 22 Dec 2026 22:54:52 +0100
Message-ID: <20261222215457.2646267-11-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_135521_033247_2421F88F 
X-CRM114-Status: GOOD (  12.37  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_ahb_probe() calls ath11k_ahb_config_irq() after ath11k_core_init(),
which has already initialised the QMI client, created the debugfs
directory, registered the PM notifier and booted the remote processor.
When the IRQ configuration fails, the error path only unregisters the
SSR notifier and frees the CE pipes and the resources below them, then
frees ab: the firmware keeps running and the QMI client, whose callbacks
post events into ab->qmi, the debugfs files and the PM notifier stay
behind.

The order was swapped by commit 166e22b38aa3 ("ath11k: ahb: call
ath11k_core_init() before irq configuration") because the ext IRQ setup
needs hw_params.max_radios. hw_params is now set in
ath11k_core_pre_init(), which ath11k_ahb_probe() calls before it maps
the resources, so configure the IRQs before ath11k_core_init() again,
as ath11k_pci_probe() does, and free them when ath11k_core_init() fails.
Nothing can fail after the firmware is booted then. The SSR notifier is
now registered after the IRQ setup, which it disables on a shutdown, and
unregistered in the new err_free_irq path.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 166e22b38aa3 ("ath11k: ahb: call ath11k_core_init() before irq configuration")
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/ahb.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/ahb.c b/drivers/net/wireless/ath/ath11k/ahb.c
index 893a3270394e6..736fd368f8c66 100644
--- a/drivers/net/wireless/ath/ath11k/ahb.c
+++ b/drivers/net/wireless/ath/ath11k/ahb.c
@@ -1285,26 +1285,29 @@ static int ath11k_ahb_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_ce_free;
 
-	ath11k_ahb_register_ssr_notifier(ab);
-
-	ret = ath11k_core_init(ab);
+	ret = ath11k_ahb_config_irq(ab);
 	if (ret) {
-		ath11k_err(ab, "failed to init core: %d\n", ret);
+		ath11k_err(ab, "failed to configure irq: %d\n", ret);
 		goto err_ce_free;
 	}
 
-	ret = ath11k_ahb_config_irq(ab);
+	ath11k_ahb_register_ssr_notifier(ab);
+
+	ret = ath11k_core_init(ab);
 	if (ret) {
-		ath11k_err(ab, "failed to configure irq: %d\n", ret);
-		goto err_ce_free;
+		ath11k_err(ab, "failed to init core: %d\n", ret);
+		goto err_free_irq;
 	}
 
 	ath11k_qmi_fwreset_from_cold_boot(ab);
 
 	return 0;
 
-err_ce_free:
+err_free_irq:
 	ath11k_ahb_unregister_ssr_notifier(ab);
+	ath11k_ahb_free_irq(ab);
+
+err_ce_free:
 	ath11k_ce_free_pipes(ab);
 
 err_hal_srng_deinit:
-- 
2.53.0


