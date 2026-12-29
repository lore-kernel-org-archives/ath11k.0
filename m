Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22AF0606A330
	for <ath11k@archiver.kernel.org>; Tue, 29 Dec 2026 05:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oSSAjnDH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rr3fXN44
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VG1vlCfjAJ5Twum8kkiwMDnJ4Z8xxe4t6p5HC/Ydpt4=; b=oSSAjnDHZHlQEdY+scEMYxGlgm
	2BgkPP/IJSJzZoNlBJzXTXdFTxw9LOtkl7zcSAQMud2uWAJzzyY4Za2R4nMJ9YpoJAasLZ01GakSx
	P3fOYcgJtlRxUk8xu9IGF+7V63rEhrilNUajPNOGFxaFiJecLYiVI4NmPbY4txVWne11pBd2HarbM
	RHGmIDNAjF4aw5tCSHqjXd7l3YB3zCihPobdJMdDLu67GvR+d+eU5xuDfJnEN9mXwCAYO/NEXFPbb
	0c+7NEnn4tNLKUBCd4Cp4q9w+nqc/Jvy7CquwtK+vTAxQ8Dm72gsAJXWPkiUZnknLXpPAx0foZqtK
	YtANvKwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiPpg-00000003RLq-3Ekl;
	Tue, 29 Dec 2026 05:33:12 +0000
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiPpe-00000003RLV-1toK
	for ath11k@lists.infradead.org;
	Tue, 29 Dec 2026 05:33:11 +0000
Received: by mail-pl1-x62b.google.com with SMTP id d9443c01a7336-2f402a8ae66so11841715ad.2
        for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 21:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798522389; x=1799127189; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VG1vlCfjAJ5Twum8kkiwMDnJ4Z8xxe4t6p5HC/Ydpt4=;
        b=Rr3fXN44cZFZxfjekrcjr70oFRe8O49+mBywPJTcRkvC1+2ZJY2qVypzPX/gf8TYJG
         9F9oNSPYpPDJwVnm67Ic1CPAg4faQbbilceOXlf4WuE2wkQ+46QmLwC/rIgctJIK8BxU
         o3T/8FERHg0ib8yDZzYRjlPuo8/Fg6z0Ty1h03zjbjE37JCtLABuGgcu2Io+hGTwIuM/
         1VuvLC62k+az040grPOgxvmtEdhzwip233akfW0LZVIx9vT5BEhldpkRlZ5vuUrCGRY3
         muIQk5nsXkqj4Lz5u0rhR48WLgsiL0hCuwi/JoUDDXemXOPhIYrq1t7efqgdbmcRIWLM
         i6Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798522389; x=1799127189;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VG1vlCfjAJ5Twum8kkiwMDnJ4Z8xxe4t6p5HC/Ydpt4=;
        b=uxGpSH+N4u6KNLGP2zMLH3nkUQZVn7JdFYuc5xAq2WS1jrDxB3/9eZWp/QYo74x3Gu
         hlsWGL4rtzL0c3ODvyy4p3bDeSSHF3RDa3noS7J8vgYg3XcdAIDULIIwXbPFt5L1S292
         NvkWP+9ItBJhWx+AgC6cuJI5p0jyAsjlNUhyyJ2Qe7gLtvSBOSAqQK8fNz3nxW1n+IrH
         wCI5sAzYAL/6Ak+hmOtwcdDQ01HoSJkZzsH15NVlOuzdKv1dYGPNZFt+jznqxzvvEGf4
         aBURcfdUFgWxRZlZwKUu3pSwA9IBPQ1ugwcMuNiq5UJUGbT6BJ1DxRRtFzTm7V2JD718
         vb0g==
X-Forwarded-Encrypted: i=1; AL+hErFs5R6TP3ZBzEIj8FHOXgguX3TrNRNi5Haexi7Er39RsxOP+9pQT+nUow9LUhAaiHuZKt390D0=@lists.infradead.org
X-Gm-Message-State: AB4q+uGq7Vq59u9Vdiv3lw02+XrYJrm5zPK/FC2kGvd+j4NifVax1q/k
	FdrlhDUfRrFkH+LY+qZj/QH/QKUhsQdLtnpnnnCR9SgUYr7WMHPKudw1nD1mkNznyBo=
X-Gm-Gg: AZFdTZdFwmxveLqgblE+1MQ9tTKRKfkgGBB3FcIMKQsPlpk7xZFz+xUvy2EF0CmJsr5
	DP9AWmXkyjsSLg/Mpp6IOmv8o0hX/qKLIPz/EhXBCMD72T0F3ft6Bg+SI6w6k68vv3LtlWUIP0J
	xP7giJI+cbp4fYfBTlh/yUXyoj/jhn4ma5/sZ60HodkicZfYpBycK3QA18rlJXfG598QwMf/w5t
	GpQ6WbvnKTTLI0Ypwqaqw5wJYgRwjBvXtsQCDcIU9GPu/ho0Ke12mCB0BaKmkOqRO1HyIYnkU6a
	9CKBCJJiH6+OkUjqLgL5BEtVgjKuZZ3XlEQyEMsu7TIjN4KYBxAbOoKcSIsotUpKBwOrvHpEHPf
	XScAs1gstnxcudYfRtWAlZfcNpuDtfpS1G1R+RMGOE5+6xHvHmfgsZ33H7z6kioa+pwwyTPGl3u
	pohhYt9FQHjeWbBwltagH0MxudeyHzmM0F8Q8Nm2TZPWzN0nfaGXOs68eXcGnmXovCrKQ/GpeMh
	xKyseg65Ke9untTTcEXYi/6swj6dsvM6+UbejO7ObtpKgSE/6su4fIl4PTWN/KQbIMSCjJMtZGH
	T93sMjMjN6L87xT0a5YaDOmxIXelR7ZCVm5aJ8CvIPCPzgTz6JkhKUy3LueEjw==
X-Received: by 2002:a17:90b:4b89:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3bbbaf64feamr30581109a91.2.1798522388957;
        Mon, 28 Dec 2026 21:33:08 -0800 (PST)
Received: from gmail.com ([219.142.237.12])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcaa9cb2bfsm4244547a91.3.2026.12.28.21.33.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 21:33:08 -0800 (PST)
From: Ziyu Zhang <ziyuzhang201@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Hari Chandrakanthan <quic_haric@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	baijiaju1990@gmail.com,
	Ziyu Zhang <ziyuzhang201@gmail.com>
Subject: [PATCH] wifi: ath11k: Skip spectral disable command during crash recovery
Date: Tue, 29 Dec 2026 13:32:59 +0800
Message-Id: <20261229053259.48979-1-ziyuzhang201@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_213310_523246_C83FBF5E 
X-CRM114-Status: GOOD (  11.21  )
X-Spam-Score: 0.8 (/)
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During hardware restart, ath11k_mac_op_start() holds ar->conf_mutex and
waits up to 10 seconds for ab->reconfigure_complete. However,
ath11k_core_restart() only completes ab->reconfigure_complete after
ath11k_core_reconfigure_on_crash() returns, and that path calls
ath11k_spectral_deinit(), which takes ar->conf_mutex to send a spectral
disable WMI command:

  ath11k_mac_op_start              ath11k_core_restart
  -------------------              -------------------
  mutex_lock(&ar->conf_mutex)
  ath11k_mac_wait_reconfigure()
    wait_for_completion_timeout(
        &ab->reconfigure_complete)
                                   ath11k_core_reconfigure_on_crash()
                                     ath11k_spectral_deinit()
                                       mutex_lock(&ar->conf_mutex)
                                   complete_all(&ab->reconfigure_complete)

During crash recovery the firmware has already been reset and
ath11k_core_halt() has cleared ar->arvifs, so sending a spectral
disable WMI command is unnecessary. Pass a fw_reset flag to
ath11k_spectral_deinit() and skip taking ar->conf_mutex and calling
ath11k_spectral_scan_config() during crash recovery. Leave sp->mode
untouched under sp->lock (it is protected by ar->conf_mutex,
ath11k_spectral_get_mode() already returns ATH11K_SPECTRAL_DISABLED
once sp->enabled is cleared, and ath11k_spectral_init() resets
sp->mode before re-enabling).

Fixes: 161c64de239c ("ath11k: disable spectral scan during spectral deinit")
Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
---
 drivers/net/wireless/ath/ath11k/core.c     | 11 ++++++++---
 drivers/net/wireless/ath/ath11k/spectral.c | 18 +++++++++++++-----
 drivers/net/wireless/ath/ath11k/spectral.h |  4 ++--
 3 files changed, 23 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index b58dce133244..a17856886553 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2070,7 +2070,7 @@ static int ath11k_core_pdev_create(struct ath11k_base *ab)
 	return 0;
 
 err_spectral_unregister:
-	ath11k_spectral_deinit(ab);
+	ath11k_spectral_deinit(ab, false);
 err_thermal_unregister:
 	ath11k_thermal_unregister(ab);
 err_mac_unregister:
@@ -2121,7 +2121,7 @@ static void ath11k_core_pdev_suspend_target(struct ath11k_base *ab)
 static void ath11k_core_pdev_destroy(struct ath11k_base *ab)
 {
 	ath11k_cfr_deinit(ab);
-	ath11k_spectral_deinit(ab);
+	ath11k_spectral_deinit(ab, false);
 	ath11k_thermal_unregister(ab);
 	ath11k_mac_unregister(ab);
 	ath11k_core_pdev_suspend_target(ab);
@@ -2336,7 +2336,12 @@ static int ath11k_core_reconfigure_on_crash(struct ath11k_base *ab)
 	ath11k_thermal_unregister(ab);
 	ath11k_dp_pdev_free(ab);
 	ath11k_cfr_deinit(ab);
-	ath11k_spectral_deinit(ab);
+	/*
+	 * The firmware has been reset and has no spectral state to clear.
+	 * Sending a disable command would take ar->conf_mutex, which
+	 * ath11k_mac_op_start() holds while waiting for recovery to finish.
+	 */
+	ath11k_spectral_deinit(ab, true);
 	ath11k_ce_cleanup_pipes(ab);
 	ath11k_wmi_detach(ab);
 	ath11k_dp_pdev_reo_cleanup(ab);
diff --git a/drivers/net/wireless/ath/ath11k/spectral.c b/drivers/net/wireless/ath/ath11k/spectral.c
index 03af39071839..e01cda7f1f8f 100644
--- a/drivers/net/wireless/ath/ath11k/spectral.c
+++ b/drivers/net/wireless/ath/ath11k/spectral.c
@@ -897,7 +897,13 @@ void ath11k_spectral_reset_buffer(struct ath11k *ar)
 		relay_reset(ar->spectral.rfs_scan);
 }
 
-void ath11k_spectral_deinit(struct ath11k_base *ab)
+/**
+ * ath11k_spectral_deinit() - tear down spectral support
+ * @ab: the ath11k base
+ * @fw_reset: true during crash recovery when the firmware has already been
+ *	reset and must not be sent a disable WMI command
+ */
+void ath11k_spectral_deinit(struct ath11k_base *ab, bool fw_reset)
 {
 	struct ath11k *ar;
 	struct ath11k_spectral *sp;
@@ -910,9 +916,11 @@ void ath11k_spectral_deinit(struct ath11k_base *ab)
 		if (!sp->enabled)
 			continue;
 
-		mutex_lock(&ar->conf_mutex);
-		ath11k_spectral_scan_config(ar, ATH11K_SPECTRAL_DISABLED);
-		mutex_unlock(&ar->conf_mutex);
+		if (!fw_reset) {
+			mutex_lock(&ar->conf_mutex);
+			ath11k_spectral_scan_config(ar, ATH11K_SPECTRAL_DISABLED);
+			mutex_unlock(&ar->conf_mutex);
+		}
 
 		spin_lock_bh(&sp->lock);
 		sp->enabled = false;
@@ -1034,7 +1042,7 @@ int ath11k_spectral_init(struct ath11k_base *ab)
 	return 0;
 
 deinit:
-	ath11k_spectral_deinit(ab);
+	ath11k_spectral_deinit(ab, false);
 	return ret;
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/spectral.h b/drivers/net/wireless/ath/ath11k/spectral.h
index b582f2c36c08..5c85c80692d0 100644
--- a/drivers/net/wireless/ath/ath11k/spectral.h
+++ b/drivers/net/wireless/ath/ath11k/spectral.h
@@ -42,7 +42,7 @@ struct ath11k_spectral {
 #ifdef CONFIG_ATH11K_SPECTRAL
 
 int ath11k_spectral_init(struct ath11k_base *ab);
-void ath11k_spectral_deinit(struct ath11k_base *ab);
+void ath11k_spectral_deinit(struct ath11k_base *ab, bool fw_reset);
 int ath11k_spectral_vif_stop(struct ath11k_vif *arvif);
 void ath11k_spectral_reset_buffer(struct ath11k *ar);
 enum ath11k_spectral_mode ath11k_spectral_get_mode(struct ath11k *ar);
@@ -55,7 +55,7 @@ static inline int ath11k_spectral_init(struct ath11k_base *ab)
 	return 0;
 }
 
-static inline void ath11k_spectral_deinit(struct ath11k_base *ab)
+static inline void ath11k_spectral_deinit(struct ath11k_base *ab, bool fw_reset)
 {
 }
 
-- 
2.34.1


