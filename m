Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD41060A3810
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 23:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tV1Cwvc6;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nL0ZlXfb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G+QmDNYO/WW1bOoArnuv6wwynqtHF1RDZGCLYuh1WE4=; b=tV1Cwvc6x1u0Wz
	efI9Nr0isO4K9KP1iVx6o9l3TOMyNO7gPO0ChRhnYkctHn8125sAwgYJj6/k6/KeZfr8/7COh+X5N
	nn+TjRbPT7RTzv1Uk56/Ou5zOhubXzhRgc7DaJctv2akjAKc0gj4qekxnCDljREUNS23piffF2AJW
	EE8+sME/3h+8Ov8k4QxcU7S7U7pqa3PW1EBIeollr2hhCHsjc0SmPMc3M+F5Se0tbwYBCZFn5A8fm
	CkP6sbi/kVXZZnokrg2iqExcfqsPECkVfJiY35CMkf5rOQtOKypoo3Gb72zxTJ5KrkZEGgU9gmFL/
	ngdqQhX0p4EIUFjLRRNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLIB-00000004Cv8-04sj;
	Sun, 06 Dec 2026 23:05:15 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHw-00000004CEr-35yC
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 23:05:13 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c553eed3da8so130123266b.1
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 15:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598298; x=1797203098; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+QmDNYO/WW1bOoArnuv6wwynqtHF1RDZGCLYuh1WE4=;
        b=nL0ZlXfbXCxjvIPN27T5cFzk2MBVZ6AhOOyQLZP+GtU5ky9cJ9O+I+MW5avBTxf9Od
         tDkk2+rJBFNXF2/HT46syTce342COnTCPII5ZHqLo/zJDfA3aQJ3ab0GeaZEC+YizdrP
         aN7WNVKRDF5C8MSnb5Wnf7nzaAbZnwVS0QN28Udl2dbyAVxArDp7CFJPGoRm3SiHvcUj
         Mhrky3Xzo9ss8cKOxgVmSP7C6hHa1VCj69KJVVoo/tsUGomGBhglghPF19Diyo3TLLtJ
         n5PGnoWA0OVBXnmw4w0KM9EpDpPGY5tb+ZH1u/dcotHoM8fSiqyRwWMjV32VEgcVY/R6
         c4pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598298; x=1797203098;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G+QmDNYO/WW1bOoArnuv6wwynqtHF1RDZGCLYuh1WE4=;
        b=bCO7p3GsrGF9wbmywKEhAy9XiCWCeh6TmlCv3r2Zp9mTwMeDuFsgDa801i1cjTz4gD
         ogOkpq/xV4kl3+lajNTlqCnaAjwwlcZcmGYwimInRpsLuUvLGR7Z9lrI/+7Ialn1jbzH
         5eIy0vxRs6Ih8kzGzzTPnfdeA3t2AyYwJbNAJUiE9ERvd7Fb2BsSuvGnilKpm4T0yVMt
         dL4wc2AaVH4iNxNXxMv1LmLtvYo20ZNLJeWjwn3bkfns/iTDZH3ZszP8xjAwnZxbc2Ou
         IJmoX9B9YlmDw0ten8Fg9Pee7nlgApdphvKDvMJlsJg/GpzVO9saEv3N3sYXEr4gLhpO
         bHLw==
X-Gm-Message-State: APuU4Z9xH89BKHaebRHtMvt00a+MsskeuK0/EPhHg1Q96w1k3OxpAQdU
	lQKr707rngT7s/bwVlO8WwZuI9JcvQNey0T5M+TCS4s8vdyFJLP4umLER/jKiXnsjw==
X-Gm-Gg: AZFdTZd9sbyul2h9yP1DF4oCdPweiX6ovaBgEGnWH35n2arZ6iJyJ9la7qekCzefD48
	T4VvSaKXcbEIpIY7ZNMCKpNz8pfYyz5XDWB+s3NsS8B5Ssqj687Te1mryp3ePxsYtHaSn1/LwNE
	Bq9xJmLY92NatuVcftWyohVvR9m0rBUxxE65HpwSYsw7X453PvlMlDsDNCKZXpRxxoKkBZsWhAA
	3E4UV7yRW8zIcdwyJC5QCmATMfPkQD1RFXrqfTPpUeEDQP/dgN8bmzc5h4Ih7TSqYsDGO19xCHi
	wXZnBXoNFhC5gJLm59+ueM1A7+Ng1PYhSByaqChBkzWPcpKnSTbBOqYe8GBJLcg0XfR9Ztuh6nh
	XniE82lM8JNZf357tDOhlqmqwFoJk0kGqshorzp/c5Es9U8TMSkw/8qVqIVkwX6B7XrUNhoV1qW
	JkRcONh2Wov76Ngg8MPgtVQJY4X64fnaiAMuwuBIyzPvV5+GIOLlut009xGj+h9PD6X9ihnFCJ6
	TUhuK1G+o6/E222NtJdvM0DzQoi6SPDNJVJJm85dxVtuejUVmazxQMPs57adISFlxCCk/fcB1dw
	PLFH7gqXmNmXR3v4xF1OZtsRPQQpRxbMZZNbh3DBiOhJ+NgxGe13I7Q0Vbpp4rWkHMfKuXdYBnT
	xaFHAZsuoSO0JyoGSODatWCmvdv532phGjR+jI8zA0+orhJd66E3SyAnP4SX3HcDILK40wMm2S5
	bmqb4Qpnkts8mjyeYelT23gH57mZyHkUPnlI+QIvsr22cjs2ttyDwBhTYHdJtAS2Z+JU/Hh37r8
	wkHVerux+7JDTLI20jyD15+4WgT6bcA5spRAWUNdFS9w1Hx8t+hklUMnDhrsZlEUZ8WrY3tCWMC
	pnsJQ0iGA5XufryzQ7t+1OTGTQ87LzZpzV06luwNzXQ=
X-Received: by 2002:a17:907:3f0a:b0:c42:3a77:80e5 with SMTP id a640c23a62f3a-c526246ad25mr537399266b.29.1796598298107;
        Sun, 06 Dec 2026 15:04:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:57 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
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
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 12/13] wifi: ath12k: do not skip the reset for a crash during a restart
Date: Mon,  7 Dec 2026 00:04:35 +0100
Message-ID: <20261206230436.620621-13-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_150500_914005_1E884D81 
X-CRM114-Status: GOOD (  22.87  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath12k recovers from a firmware crash in ath12k_core_reset(): it halts
the radios, power cycles the device and, once the firmware is back,
ath12k_core_restart() asks mac80211 to restart every hw. The reset ends
in ath12k_mac_op_reconfig_complete(), which marks the hw on, reports
its radios recovered and, after the last one, decrements reset_count
and completes reset_complete.

If the firmware crashes again while mac80211 reconfigures the hw,
the new reset finds reset_count above one and waits up to 20 s for
reset_complete, as for a second report of the crash already being
handled. The running reconfiguration goes on against the crashed
firmware, with WMI commands failing under ATH12K_FLAG_CRASH_FLUSH,
and ends in reconfig_complete(), which reports the radios recovered
and completes reset_complete. The new reset then skips itself: the
firmware stays crashed and nothing recovers it. If the reconfiguration
fails instead, the new reset runs only after the 20 s timeout, and
reset_count stays one too high from then on, so every later reset
waits 20 s as well.

A crash reported after the firmware of the previous reset is back is
a new crash. ath12k_core_restart() records that the firmware is back
in ATH12K_FLAG_RESET_FW_READY. A reset that finds the flag set ends
the previous reset in its place, counted as a failed recovery so that
the limits on consecutive failures still apply, and runs as soon as
the restart work that set the flag has finished; reconfig_complete()
ends the reset only if it clears the flag itself, so exactly one of
them ends it. A restart during which the firmware crashed leaves its
hw on, as a hw that runs when the firmware crashes, without reporting
it recovered or ending the reset. mac80211 holds the wiphy lock across
the reconfiguration and the reset takes it before it halts the radios,
so the reset then halts the hw and has it restarted like any running
hw. A reset that waited skips itself only if the firmware has not
crashed again since the previous reset brought it back. A reset zeroes
recovery_count only once ath12k_core_post_reconfigure_recovery() has
taken the wiphy lock of each hw, so a reconfig_complete() of the
restart it replaces, still running, does not count toward it.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/core.c | 44 ++++++++++++++++++++++----
 drivers/net/wireless/ath/ath12k/core.h |  2 ++
 drivers/net/wireless/ath/ath12k/mac.c  | 16 +++++++++-
 3 files changed, 54 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index f29935b2253a1..0a7abd8d97cc9 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1717,8 +1717,12 @@ static void ath12k_core_restart(struct work_struct *work)
 	}
 
 	if (ab->is_reset) {
-		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags))
+		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags)) {
 			ath12k_core_reset_done(ab);
+		} else {
+			/* the reset ends once mac80211 has restarted the radios */
+			set_bit(ATH12K_FLAG_RESET_FW_READY, &ab->dev_flags);
+		}
 
 		mutex_lock(&ag->mutex);
 
@@ -1765,7 +1769,21 @@ static void ath12k_core_reset(struct work_struct *work)
 
 	reset_count = atomic_inc_return(&ab->reset_count);
 
-	if (reset_count > 1) {
+	if (reset_count > 1 &&
+	    test_and_clear_bit(ATH12K_FLAG_RESET_FW_READY, &ab->dev_flags)) {
+		/*
+		 * The firmware that the previous reset brought back crashed
+		 * while mac80211 restarted the radios. That reset is over and
+		 * failed; this one replaces it once the restart work that
+		 * brought the firmware back has finished.
+		 */
+		ath12k_warn(ab, "firmware crashed again during recovery\n");
+		flush_work(&ab->restart_work);
+		atomic_dec(&ab->reset_count);
+
+		ab->reset_fail_timeout = jiffies + ATH12K_RESET_FAIL_TIMEOUT_HZ;
+		fail_cont_count = atomic_inc_return(&ab->fail_cont_count);
+	} else if (reset_count > 1) {
 		/* Sometimes it happened another reset worker before the previous one
 		 * completed, then the second reset worker will destroy the previous one,
 		 * thus below is to avoid that.
@@ -1775,26 +1793,38 @@ static void ath12k_core_reset(struct work_struct *work)
 		reinit_completion(&ab->reset_complete);
 		time_left = wait_for_completion_timeout(&ab->reset_complete,
 							ATH12K_RESET_TIMEOUT_HZ);
-		if (time_left) {
+		/*
+		 * The previous reset ended. It covered this crash unless the
+		 * firmware it brought back has crashed again since.
+		 */
+		if (time_left &&
+		    !test_bit(ATH12K_FLAG_CRASH_FLUSH, &ab->dev_flags)) {
 			ath12k_dbg(ab, ATH12K_DBG_BOOT, "to skip reset\n");
 			atomic_dec(&ab->reset_count);
 			return;
 		}
 
-		ab->reset_fail_timeout = jiffies + ATH12K_RESET_FAIL_TIMEOUT_HZ;
-		/* Record the continuous recovery fail count when recovery failed*/
-		fail_cont_count = atomic_inc_return(&ab->fail_cont_count);
+		if (!time_left) {
+			ab->reset_fail_timeout = jiffies + ATH12K_RESET_FAIL_TIMEOUT_HZ;
+			/* Record the continuous recovery fail count when recovery failed*/
+			fail_cont_count = atomic_inc_return(&ab->fail_cont_count);
+		}
 	}
 
 	ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset starting\n");
 
 	ab->is_reset = true;
-	atomic_set(&ab->recovery_count, 0);
 
 	ath12k_coredump_collect(ab);
 	ath12k_core_pre_reconfigure_recovery(ab);
 
 	ath12k_core_post_reconfigure_recovery(ab);
+	/*
+	 * Only now: post_reconfigure_recovery() took the wiphy lock of each
+	 * hw, so a hw still finishing the restart of a replaced reset has
+	 * counted already.
+	 */
+	atomic_set(&ab->recovery_count, 0);
 
 	ath12k_dbg(ab, ATH12K_DBG_BOOT, "waiting recovery start...\n");
 
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index f52f50edbeb2a..5a996636f4d9f 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -289,6 +289,8 @@ enum ath12k_dev_flags {
 	ATH12K_FLAG_FTM_SEGMENTED,
 	ATH12K_FLAG_FIXED_MEM_REGION,
 	ATH12K_FLAG_MULTI_MSI_VECTORS,
+	/* the firmware of the reset in progress is back */
+	ATH12K_FLAG_RESET_FW_READY,
 };
 
 struct ath12k_tx_conf {
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index cbd9a770a335f..e804f60187af8 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -13626,6 +13626,18 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 	ah->state = ATH12K_HW_STATE_ON;
 	ieee80211_wake_queues(hw);
 
+	/*
+	 * The firmware crashed again during this restart. The hardware is up
+	 * like a running one, and the reset queued for the crash restarts it.
+	 */
+	for_each_ar(ah, ar, i) {
+		if (test_bit(ATH12K_FLAG_CRASH_FLUSH, &ar->ab->dev_flags)) {
+			ath12k_warn(ar->ab, "firmware crashed while pdev %d was restarting\n",
+				    ar->pdev->pdev_id);
+			return;
+		}
+	}
+
 	for_each_ar(ah, ar, i) {
 		ab = ar->ab;
 
@@ -13650,7 +13662,9 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			/* When there are multiple radios in an SOC,
 			 * the recovery has to be done for each radio
 			 */
-			if (recovery_count == ab->num_radios)
+			if (recovery_count == ab->num_radios &&
+			    test_and_clear_bit(ATH12K_FLAG_RESET_FW_READY,
+					       &ab->dev_flags))
 				ath12k_core_reset_done(ab);
 		}
 
-- 
2.53.0


