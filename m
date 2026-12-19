Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11393606A331
	for <ath11k@archiver.kernel.org>; Sat, 19 Dec 2026 06:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uhfcmKRt;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=q2LVZqJ9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cOfZQo/krVJXcXklpnMvEpay9S3BQhvKBAh7mcK4xAQ=; b=uhfcmKRtNq+iYP
	zkvwX9Me1hWVKMFS7NX1+VdDLN7eIQ5EEQU4Zv9uYqp6gG6RR8yXOBrfhfy85mbrp284Df0hOT8lZ
	niKewPPm6/9crhtUTqbz/15qyjWG2LaP6WvkzIn1bdvJNbB6AM6UCh4BGApL1avZdItt0/QmosR1Y
	idDHRl2DFMAhuidgZoPtTSnr3mrKEuykLinOGxOvt81aybggm8x8bgc0io6zstmkiQmxzgU1TuQpa
	3LSRdyg3fOc41HLbouutp0gJd4HSnYKR8S1986d6lspZQ6lWJN8xknBhKtPhFptQIbGaaoWBQ8C74
	tJTDfQKNN8YggknYTCoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenWG-00000004A3v-2HG2;
	Sat, 19 Dec 2026 06:02:12 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUY-000000048Xd-344X
	for ath11k@lists.infradead.org;
	Sat, 19 Dec 2026 06:00:52 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c56c8410f28so238607366b.0
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 22:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660025; x=1798264825; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cOfZQo/krVJXcXklpnMvEpay9S3BQhvKBAh7mcK4xAQ=;
        b=q2LVZqJ9nqmnTaYxsvd/dr0W9KbkWpyPmcZLzislzbEK5ADBiBy9ipZMU+P2g5gbPz
         KHDoSlHNsCVnh4wtlLJsHDAuq1rbnvZQLA8MxBrD5Q9Izb7sY+XqVtYp0Oipi6mRGXMQ
         Xaq0xfjmNqYgAnK2l5RFOjMhVASsHkiDIjPLiSY9TjbrCtZ8VY/vdnOgPegi51t/f7nb
         4iRVbKec/u6nDYykjNWLbBlptUtg0wpNhbddUzOdNda0lb5qTq92FdzUMARxZPa2eT0Y
         1P+CswPckV0d8La+MXcSoiyQlYTmYPwI4X8AeOpNCd3UbEKpQ9XEBmIJJ2OKbu8m/N6b
         FLnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660025; x=1798264825;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cOfZQo/krVJXcXklpnMvEpay9S3BQhvKBAh7mcK4xAQ=;
        b=TstBCm844yGhgNjZ7acC1UqbqHdRa6NCarQSdt+IxUJPHS1M2iKipdzwbPxVhCtERX
         3J4lh9Lc/AL8UwQHyo+DoJN/VgjV9RBBjBIDzzsCvmnmIx/1ZeBUeKwBKVaIzS3k9kLA
         /B5qFfnbqVojBukXVNpMRFKwPDV6qIuZ/4R0AIAgNHh4A77kKfxOXAg36QnIOU1aiEb3
         eTOc1XvPxWaz7105Nr4TcsSzU/TZcwU8V3/XIx+VLuDxOPG4Df/vZRW2d8E/lu+3kZ5f
         LYQq0xajM8qgA3IozIy7rkwhAo/C1rKkIMPrS3bahIFjyD3yXeyNJIsHPWSQsCPzHtmZ
         +WTQ==
X-Gm-Message-State: AB4q+uGACnaSJV8dYcxgx6FLaGrfHKXiH9UpOIUyQpB3XmRcw+tQ9mOi
	D78puLlIgx7H+OmKW+UF1pXkw6SLtxIy5Z8GhCm3OjFjJarDqohPDeVCjuGU3CdaYQ==
X-Gm-Gg: AZFdTZctZVcash59mmfqrtBgbA4gTtDQ2Z/xia7jMhcWUmry3TuWkUkEWKSfOYc0oZy
	O0wex4VpcKym4OspFvJhn3YKVtKcGLpEB3PIylbL8lfjLYxa5eqAoPu9lvue0StkZyNyOfqI39n
	m/d4ZK/gS0REQgpFW9BO8bQHTobLe9m+rlRgcRvC3/O4YWP2D+J4Cnk1Iw+d91OA288zB4o8SmJ
	ZabK02xG2T27R4QaZciNuHPWug2g2rjruVo76tQw1X71SXowFJoJI4E46KpFACBQc4JBCFP9KGL
	M6a4za8cGXC9h3ZeE9ONnuVsHwx2GmMkqkijXFBCTMxsrj3+V44Tl6z7oo8anD+ThBYw9VR+DgJ
	ZlTAcm8QZo2gMVBNJ1+IrkXoQ41xOMHcErjK8NOOlIDUaKJ+FsiBsO9yfw4uc9ax5jZnQ90pzMH
	GoQhgBEYxehHSdjadEcHrLvu/jUbRgmaYMGFvwBCX7MhswclS9H4ym84OnBughHYRccWHS1EpFq
	idI1yTgM6tGKvVo8RJGP0J+oYtauSRiqPPFAeT9WfsL1+yHEIrVRcPemYRqwtNoeL0EL8szn/oL
	BXTmnzTyjT20zQip9is9hp+gy+9ZCO4ngYs9U+NKlFcYMMqzI4ywF8kw0LJogLjQ5AtcCVdAI0a
	li/PPnJ5avMlAqH4qRcjBEiaMeX4K4tBNLo1vxALhIJZpN7q2N3ZUounLQ1ND9RSNGI7KEB2TZX
	qsClNufY1ElfOCfqiaVOWoUr9VcevMwen4855ZF7ynQx/iSIjjlwGUw4vwDneUchkgzAeFO21eF
	8tqN/XnVpiwCw3QywW0YswqELKHQFvs7xGftPDWcdInzYA8HOXRUmN3GP+5ngVGduAG+i/1xe+6
	/K+O3UNhkt2/4OFbGfEOH2ulsolS5f6+jQ==
X-Received: by 2002:a17:907:3c86:b0:c52:5ee1:f2c with SMTP id a640c23a62f3a-c59914bd0demr147956566b.26.1797660025115;
        Fri, 18 Dec 2026 22:00:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:23 -0800 (PST)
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
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 12/15] wifi: ath12k: clear is_reset before a reset ends
Date: Sat, 19 Dec 2026 06:59:53 +0100
Message-ID: <20261219055956.3803827-13-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_220026_869287_CAC29A23 
X-CRM114-Status: GOOD (  14.26  )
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

ath12k ends a reset, in ath12k_mac_op_reconfig_complete() or in
ath12k_core_restart() for a device that is not registered, by
decrementing reset_count and completing reset_complete, and only then
clears is_reset. A firmware crash reported in between queues a reset
that finds reset_count back at zero, does not wait, and sets is_reset;
the late store of the ending reset then clears it again. The new reset
runs with is_reset clear, and its ath12k_core_restart() does not
restart the hardware.

Move the two copies of the end of a reset into ath12k_core_reset_done(),
which clears is_reset and fail_cont_count first and orders those stores
before the decrement with smp_mb__before_atomic(). The
atomic_inc_return() in ath12k_core_reset() is fully ordered, so a reset
that sees the decremented count also sees is_reset cleared, and its own
store wins.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath12k/core.c | 33 ++++++++++++++++++++------
 drivers/net/wireless/ath/ath12k/core.h |  1 +
 drivers/net/wireless/ath/ath12k/mac.c  |  9 ++-----
 3 files changed, 29 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 65cc8ba2342c5..c016fd6590c1a 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1742,6 +1742,30 @@ static void ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
 	complete(&ab->driver_recovery);
 }
 
+/**
+ * ath12k_core_reset_done() - end a reset started by ath12k_core_reset()
+ * @ab: device
+ *
+ * Called once every radio of @ab that the reset restarted has reported
+ * its mac80211 restart complete, or by the restart work when the device
+ * is not registered.
+ */
+void ath12k_core_reset_done(struct ath12k_base *ab)
+{
+	ab->is_reset = false;
+	atomic_set(&ab->fail_cont_count, 0);
+
+	/*
+	 * A reset that starts once reset_count is down sets is_reset; order
+	 * the stores above before it. Pairs with the atomic_inc_return() in
+	 * ath12k_core_reset().
+	 */
+	smp_mb__before_atomic();
+	atomic_dec(&ab->reset_count);
+	complete(&ab->reset_complete);
+	ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset success\n");
+}
+
 static void ath12k_core_restart(struct work_struct *work)
 {
 	struct ath12k_base *ab = container_of(work, struct ath12k_base, restart_work);
@@ -1756,13 +1780,8 @@ static void ath12k_core_restart(struct work_struct *work)
 	}
 
 	if (ab->is_reset) {
-		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags)) {
-			atomic_dec(&ab->reset_count);
-			complete(&ab->reset_complete);
-			ab->is_reset = false;
-			atomic_set(&ab->fail_cont_count, 0);
-			ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset success\n");
-		}
+		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags))
+			ath12k_core_reset_done(ab);
 
 		mutex_lock(&ag->mutex);
 
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 172a02dd24e1e..e0fcecfef9888 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -1309,6 +1309,7 @@ int ath12k_core_fetch_regdb(struct ath12k_base *ab, struct ath12k_board_data *bd
 int ath12k_core_check_dt(struct ath12k_base *ath12k);
 int ath12k_core_check_smbios(struct ath12k_base *ab);
 void ath12k_core_halt(struct ath12k *ar);
+void ath12k_core_reset_done(struct ath12k_base *ab);
 int ath12k_core_resume_early(struct ath12k_base *ab);
 int ath12k_core_resume(struct ath12k_base *ab);
 int ath12k_core_suspend(struct ath12k_base *ab);
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..657d06e309c6d 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -13815,13 +13815,8 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			/* When there are multiple radios in an SOC,
 			 * the recovery has to be done for each radio
 			 */
-			if (recovery_count == ab->num_radios) {
-				atomic_dec(&ab->reset_count);
-				complete(&ab->reset_complete);
-				ab->is_reset = false;
-				atomic_set(&ab->fail_cont_count, 0);
-				ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset success\n");
-			}
+			if (recovery_count == ab->num_radios)
+				ath12k_core_reset_done(ab);
 		}
 
 		list_for_each_entry(arvif, &ar->arvifs, list) {
-- 
2.53.0


