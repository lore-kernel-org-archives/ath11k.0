Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06CC606A68A
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 21:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=id/QN85u;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=UWjsG0tx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nuqFRxROssKZjBEBmW3VN5lNEIjKUAeK1z3L0RXwarc=; b=id/QN85uhkYfOM
	jUl/JhweIbVGHFC7yd6CM4t9iwWtaBtq062uSeUJeMCg4DNwfR2RMKgLSAy3+bhHv25r9su654/xu
	2fqYtc0ywuhQlC+hKU8w5UyPkV3r70fE7cJtT8bOC+XToCXoicv0aFlSNb5ymNg7T4R5m3PEHJOnD
	IhJ525Wh4l+6sJ5bGG9a2VNo84SVnMwkxhEYc5EWiUFDGyLP4818STKSWYzI32wPXM4qca1lsiH9v
	wJjgb7dd7se8CS6U/vWCNpTZAtHu7e7/obsGkgNnvIQXzmKsaAu0FvxgTJGxFsN0o5Qist3Ti41Fs
	uUAo6IY4ZdgQJZPnsj2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7p9-0000000BejZ-1ftf;
	Tue, 22 Dec 2026 21:55:11 +0000
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7p6-0000000Begf-3zti
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 21:55:10 +0000
Received: by mail-ed1-x533.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso769475a12.1
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 13:55:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976507; x=1798581307; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nuqFRxROssKZjBEBmW3VN5lNEIjKUAeK1z3L0RXwarc=;
        b=UWjsG0txo+TniVobs1NmdPYiEl9FGQOgyFBW68pNYLlsKKaxnMqvWz5eU2pTnisEr0
         m+JyinA/YYYpQ8eXXrV2uo+4GrXUbcPsNIHl6tI4ZMUy/jZb1wv4WncjI2ui3ulqq83K
         nS3ej0tWlepEbg55BZuXct7Mh/fn3QfVM+e1YO+59nmfJGPETNbqVjERTdMP/Rc1e2oj
         ANXgKjyPcnNTvWlOQFr0hL8+Icvgn2okvjUCg9WI4WGuCuZk14lsUHqFWd3csOx+znkH
         Me2w+wuMKE4gvA8vf3SQPvGys05dbnnYbfDV0CkRkdMKiQQ9BbeUbPSfw4x00kTNPYrt
         pUzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976507; x=1798581307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nuqFRxROssKZjBEBmW3VN5lNEIjKUAeK1z3L0RXwarc=;
        b=XBxl4VT0SxoH06EQNPyzG2zujfwSTtvzQDrxZxVC+sPgJLutM8nT7nZQUT9TF0iqvz
         5wxW6K70jAMoOEy/ruyyGKMblxxyMrI2RF953XUxVPvp8JDti0qd/0pzNrMNTbol2M1d
         EpZMNZsbzYz37uZhRIjXmaLNnrW95f8NVaWgid6O+X+mI0BmwVk95LZS8bzZfwbxYPsl
         gg2285VvNjZ32VngAMEG8cvvxvA1/ZPyY8hxvRsOgCDxUC8nUgDMmExKJn9g+eAEKAq8
         4DdR/UIb+8DZJbYWa3U83JMGElTiS1S0bzJC5mr7En4N/rHvaRPPpyd4CuqF5YlhOcdG
         RYJg==
X-Gm-Message-State: AB4q+uHbWnZMQT5jGMmOZysb4vDmiKwCfHS/a/5VoPt6a0PsbHeJEgSW
	7q85m2I1FP7Iu2zUaz4XRT/zC/OxoeSZ6dAYigdJNqyIG0Yq0dV3fp5PkgTPt0fmhw==
X-Gm-Gg: AZFdTZdYpf7NmpIBs3p1VwvwwauTO4S3rrddF0WrsYwDY6guUQts4/oYQVg5r1hTzFB
	FXPuKwMSQY+Pani4XYdatJWCRCsbrqqS2k4zzuOxY204uec8gTVIeXsD0P9j/NnzBPOPVyXl5aO
	+90J1c1tXGhZLDNbMl78HKQHI2NExOiX/4OAS6RRpdKIgHu+qicOp2S16Uerqkgizbp53XGmbCA
	GBYX+qWilvF0R+mk2aruikfeRpi5PQPqRx9vTbNsty/x8oOthud3Kci/gt8XPTnI3rQo7Ae3NDQ
	5oRdBkx0pZBnXp31xLl8+BDCuJn6J3F93dNHiR9ty+UdBv5szlSW1BW2QZctZCq9f3j0c7u/eAd
	GrjgCFPl7pLjSCMcOANInY5wVTxxJUAatAduvgRqU5GeRSoqbiSQTIJVkezYmaEz8TjybMliZCw
	S5BWqAy2zPLhX9I8kDdRphBrQLJ5a3cMustFZNWMct2k/vKraNHTi/1Q676G/Cl1gKPkR5tAIxL
	pR4DqSmohtUNwD7dkdc3MqrPFmCCFKwrR16i8AuQDkxxJqW9q/dOww8TwctowFkiNdc4yT+QXTs
	VKX/0k2/Czw7Wvi1jstJTrbKFiFN/ITyOC3FmSVR+ejX1mdlQKLUTRccbKdFMTvAkTdd9nJDR6s
	XFzLEJIkM111cAZ05SQ/hQDJYsJ+bZvFTvwjxMvFuPtH6e3CS6xzY6pjIzdGDYDJekG5Fi39YgV
	5/XCvFLH35o3XbOnm0crgUVnOmapL9HaxrQP++hDUYPTXXRqQ9/LeafpEMtWbxlL3lVEXCiVIwH
	VJ/3BgkuoR5A+jMoZMcRzDmAnlN+N4ozLaBUpylHGyZkV5QA4Pb4u2Ydj/fNyvy7j9bbgMEjHeI
	vT1L1C+2jiFbJ77iJgokI4duky8N/tKAAeVnWcIkdwgoNUV2+Qvf
X-Received: by 2002:a05:6402:e84:b0:6bc:6dae:9b6f with SMTP id 4fb4d7f45d1cf-6d30055b260mr2073843a12.42.1797976506885;
        Tue, 22 Dec 2026 13:55:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:06 -0800 (PST)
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
Subject: [PATCH ath-next v5 03/15] wifi: ath11k: keep the srng allocations when a firmware recovery fails
Date: Tue, 22 Dec 2026 22:54:45 +0100
Message-ID: <20261222215457.2646267-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_135509_038921_7C10F908 
X-CRM114-Status: GOOD (  16.80  )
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

Since commit 32be3ca4cf78 ("wifi: ath11k: HAL SRNG: don't deinitialize
and re-initialize again") recovery zeroes the hal state instead of
freeing and reallocating it, but a failed recovery still calls
ath11k_hal_srng_deinit(). This frees the ring pointer buffers and the
ring configuration, which only probe allocates, while the rings still
point into them. Driver removal then walks the copy engine rings through
the freed buffers:

  ath11k c000000.wifi: failed to reconfigure driver on crash recovery
  ...
  Unable to handle kernel paging request at virtual address
  ffffffc080ee5090
  pc : ath11k_hal_srng_access_begin+0xc/0x60 [ath11k]
  Call trace:
   ath11k_hal_srng_access_begin+0xc/0x60 [ath11k] (P)
   ath11k_ce_cleanup_pipes+0x16c/0x4cc [ath11k]
   ath11k_ahb_stop+0x2c/0x3c [ath11k_ahb]
   ath11k_core_deinit+0xec/0x168 [ath11k]
   ath11k_ahb_remove+0x30/0x90 [ath11k_ahb]

Return the error and keep the allocations for ath11k_ahb_remove() and
ath11k_pci_remove() to free.

A recovery that fails before ath11k_ce_init_pipes() rebuilds the rings
leaves them as ath11k_hal_srng_clear() zeroed them, lock included, and
the same walk then reads the NULL tail pointer in
ath11k_ce_completed_send_next(), at removal or in the next recovery.
Nothing in dev_flags tells such a recovery from one that failed after
the rings were rebuilt. Set ATH11K_FLAG_CE_RINGS_SETUP once
ath11k_ce_init_pipes() has set the rings up, clear it where
ath11k_hal_srng_clear() zeroes them, and let ath11k_ce_cleanup_pipes(),
which every copy engine teardown goes through, return while it is clear.

The rx_replenish_retry timer posts buffers to the copy engine rings and
ath11k_core_reconfigure_on_crash() does not stop it, so it can fire on
the zeroed rings too. Stop it before the copy engine cleanup, as
ath11k_ahb_stop() does. Also test ATH11K_FLAG_CRASH_FLUSH in
ath11k_ce_send() before it reaps a ring rather than after.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 32be3ca4cf78 ("wifi: ath11k: HAL SRNG: don't deinitialize and re-initialize again")
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/ce.c   |  9 ++++++---
 drivers/net/wireless/ath/ath11k/core.c | 10 +++++-----
 drivers/net/wireless/ath/ath11k/core.h |  1 +
 3 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/ce.c b/drivers/net/wireless/ath/ath11k/ce.c
index 1e08b0970b148..af08a2a24c6d2 100644
--- a/drivers/net/wireless/ath/ath11k/ce.c
+++ b/drivers/net/wireless/ath/ath11k/ce.c
@@ -718,6 +718,9 @@ int ath11k_ce_send(struct ath11k_base *ab, struct sk_buff *skb, u8 pipe_id,
 	u8 byte_swap_data = 0;
 	int num_used;
 
+	if (test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags))
+		return -ESHUTDOWN;
+
 	/* Check if some entries could be regained by handling tx completion if
 	 * the CE has interrupts disabled and the used entries is more than the
 	 * defined usage threshold.
@@ -740,9 +743,6 @@ int ath11k_ce_send(struct ath11k_base *ab, struct sk_buff *skb, u8 pipe_id,
 			ath11k_ce_poll_send_completed(ab, pipe->pipe_num);
 	}
 
-	if (test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags))
-		return -ESHUTDOWN;
-
 	spin_lock_bh(&ab->ce.ce_lock);
 
 	write_index = pipe->src_ring->write_index;
@@ -866,6 +866,9 @@ void ath11k_ce_cleanup_pipes(struct ath11k_base *ab)
 	struct ath11k_ce_pipe *pipe;
 	int pipe_num;
 
+	if (!test_bit(ATH11K_FLAG_CE_RINGS_SETUP, &ab->dev_flags))
+		return;
+
 	ath11k_ce_stop_shadow_timers(ab);
 
 	for (pipe_num = 0; pipe_num < ab->hw_params.ce_count; pipe_num++) {
diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index f7afdd5e01b61..e29857a503b1d 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2291,6 +2291,8 @@ int ath11k_core_qmi_firmware_ready(struct ath11k_base *ab)
 		goto err_firmware_stop;
 	}
 
+	set_bit(ATH11K_FLAG_CE_RINGS_SETUP, &ab->dev_flags);
+
 	ret = ath11k_dp_alloc(ab);
 	if (ret) {
 		ath11k_err(ab, "failed to init DP: %d\n", ret);
@@ -2341,12 +2343,14 @@ static int ath11k_core_reconfigure_on_crash(struct ath11k_base *ab)
 	ath11k_dp_pdev_free(ab);
 	ath11k_cfr_deinit(ab);
 	ath11k_spectral_deinit(ab);
+	timer_delete_sync(&ab->rx_replenish_retry);
 	ath11k_ce_cleanup_pipes(ab);
 	ath11k_wmi_detach(ab);
 	ath11k_dp_pdev_reo_cleanup(ab);
 	mutex_unlock(&ab->core_lock);
 
 	ath11k_dp_free(ab);
+	clear_bit(ATH11K_FLAG_CE_RINGS_SETUP, &ab->dev_flags);
 	ath11k_hal_srng_clear(ab);
 
 	ab->free_vdev_map = (1LL << (ab->num_radios * TARGET_NUM_VDEVS(ab))) - 1;
@@ -2355,15 +2359,11 @@ static int ath11k_core_reconfigure_on_crash(struct ath11k_base *ab)
 
 	ret = ath11k_core_qmi_firmware_ready(ab);
 	if (ret)
-		goto err_hal_srng_deinit;
+		return ret;
 
 	clear_bit(ATH11K_FLAG_RECOVERY, &ab->dev_flags);
 
 	return 0;
-
-err_hal_srng_deinit:
-	ath11k_hal_srng_deinit(ab);
-	return ret;
 }
 
 void ath11k_core_halt(struct ath11k *ar)
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..593e54c59737d 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -288,6 +288,7 @@ enum ath11k_dev_flags {
 	ATH11K_FLAG_DEVICE_INIT_DONE,
 	ATH11K_FLAG_MULTI_MSI_VECTORS,
 	ATH11K_FLAG_FTM_SEGMENTED,
+	ATH11K_FLAG_CE_RINGS_SETUP,
 };
 
 enum ath11k_monitor_flags {
-- 
2.53.0


