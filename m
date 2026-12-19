Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C7D606A681
	for <ath11k@archiver.kernel.org>; Sat, 19 Dec 2026 06:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gccE4uqL;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OpWKAsQI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=a3/9reCVCHl/puzbIdXraMQOC0RTlKS8GRAm9+NEi/s=; b=gccE4uqLwB4wRf
	/nOZrveVuXXMprFSDrEsOzFjIfUDK1vuBTKZTJJQXjHwKkz6M9LvCfB7OGtbImhYEkAiGcsmnc++I
	WEK4OrR3x4PoYHgm2fzNIRmpHdUOQ57UO+nNIViaNBzpDIVXB0qhNbA1wLJeEnyd4Ta4HYugPmYqY
	FJ5oKKHHCP9+0jXvaq5sBTSaTVsfCznyAaLPG7J1ini1Mf7SpJk4S77W4Ge1t9GQpxILvHBh/7jWe
	gL8HxaVIR8wXW2/uKwVPSLr/f1fUSuxjdeeUURofxRzLW+DZyWL2duebYFVUGAwxLxbZlv3W+0QAK
	LoJA9JsZsA6pWSs3dxLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUH-000000048Ip-3Fhz;
	Sat, 19 Dec 2026 06:00:09 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUC-000000048DN-2FQz
	for ath11k@lists.infradead.org;
	Sat, 19 Dec 2026 06:00:06 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c566b9e2899so463290366b.0
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 22:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660003; x=1798264803; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a3/9reCVCHl/puzbIdXraMQOC0RTlKS8GRAm9+NEi/s=;
        b=OpWKAsQI2myKZ52p567ul1AaqhKqzS4JbUcvXw/wW4Az0qXEtqbHdUKtVpigdBxLq3
         W3HhEr3XLyxSNf1HA3s5BP7UUfOoZwsmR5PhyjIsAFUeTo/OuGTDvKOmZ+7PoK9Q/vlP
         gAdu/CY2iXS6rPbricd44re1OhbM5py0AE072RchcCKcQSM3gxCz3rX51qK13ZsWlkxi
         KC16BcSzhkclkjHjIjgx+XLwKeGOD66KafDsj/AoMQIcMO00bRUyVImxYEJjp1GjY60c
         r/ASRspOhu6fBPv2hs10baNi290DxVLR0/7ERrPIL/xCe67D8V6Aq9ARO0NbbBDh1hP1
         OjlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660003; x=1798264803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a3/9reCVCHl/puzbIdXraMQOC0RTlKS8GRAm9+NEi/s=;
        b=lhpult7Vp6sRIW+MMCR4QUL5YyALqrX4MVv8rd7Of8s7cdmRM58MIFCNgpnpC07SZt
         TwdlLEjZnjiKKiLrKSPbooe140rWm5CBDth0IOqHnMtAnRpjDUB+tHJWyxyjoTq0iNEM
         kntsbKV/4lROO3Nm1UkZUJZHEPpJdfie8FfF2R9HcUqGMlXNatjx2wCz+Zl0oJ4ADv/i
         RCEAx7awMlaDatEFUVOpV/qLnOjZPui0escYWUreZ/CVM/B+rqjJSatbsqDbLS1Oa7LD
         /lfzrQ2+ETyEsHmyokTG1NYNgvWoPWFtNytNSvzo8sQHAqrkv+lOE7jQXAOvDwGepv1y
         RNDg==
X-Gm-Message-State: AB4q+uFnPjR/kUI1St5pBGNMd7COMQEA2Vl8LZwRfyLs3AO0ViModOLE
	Fw/ijxgYMope5TrAwAEZQQAzjqH0cf4iOC6a3MEBa6Ch32PDg59EzUedX8w6o+UulQ==
X-Gm-Gg: AZFdTZdMP37AyKpPQRLagIMFb48IhHvTz4XlGh6HyANqhaoIGyUWfaLoRD7Fatzl21k
	Ik/DF9/d/B81Ov57AGcmUU6eUG1mkrJ8MOjnbkbCwM7E/idANSerUrVLVjXo4fnoUoCSVpvzDEP
	4FWlGQOkUHYMtuXcHO3spUWIjDa+ES2GmiTMYvjRKXHA6opBSB76n/QFIaeHMpTfJxNRfkBNvmf
	Vyw9sZpPke/44WY2Lq4/5Gt2285BMAFsyYO9H93zI8fScf1eeQj/GAjYwFBLRD1dhxshK8hG5YB
	cTG+uxldMcV/VE5vjJYnEcqzLGHk7dhw8cJ4Xdwf2wBN3jQF+iN6y+8H8oK7EkCvjvgnx2w53hC
	vngw68AQbWq/4ZQn1iIuyB1JxyZ4TzOCeAVNhImTWAGqBSJEXkbRDbY7FAUh8PVDycMf3d6sFUH
	R30B+mHV2QydTxD4Nz57o44LV14D5e1wgMPISBDD0Agicy734+H6jkImKorbMx6ld8LrD6Pl+LS
	y/kuEQGrlh+ykFlGwpWV/GpBMFerMMHy9jtZNCiNow73DXjUe6868YkVjzZpXg3890RbxvhIZAu
	M7LqxMRkW/brVkwFbelwSCcjNZjVonwPXZ72FQxwNldeik8/Ou8Ljc5CfY93stDx5tRViPaGo/G
	EABIC8kTMwGSYhvOGJGTvTm1XDf0hH9K3nzXN9yr4HNnr3cK+SZCummJXr47VM8SgDJMLSVzoY9
	OSJ/XwRqgWYI3UMNJJ24ZqL5T5s7VcGa0iCaTfNVgq3PXw11FB9VOe90Jtf9frFBjw09w5zfYz5
	oTJH8Wso+ceRb6bqeOlophbQo1ehNKMEZqnMhbByzijalXW67yq3UxbEkI+RABzH9gH/4vQyCbW
	Jkq6AZDAjEqX2ypUc0GC0UFvnn6bdixUNA==
X-Received: by 2002:a17:906:9fc8:b0:c55:45b4:e7b4 with SMTP id a640c23a62f3a-c599c739937mr32377466b.48.1797660002042;
        Fri, 18 Dec 2026 22:00:02 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.21.59.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:00 -0800 (PST)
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
Subject: [PATCH ath-next v2 02/15] wifi: ath11k: disable the wake CE interrupt for a firmware recovery
Date: Sat, 19 Dec 2026 06:59:43 +0100
Message-ID: <20261219055956.3803827-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_220004_647042_860FA14F 
X-CRM114-Status: GOOD (  13.33  )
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

ath11k_pci_disable_ce_irqs_except_wake_irq() leaves the interrupt of CE
ATH11K_PCI_CE_WAKE_IRQ enabled so that the firmware can wake a WoW
suspended host. WCN6750 uses it as its ce_irq_disable hif op, so
ath11k_core_reconfigure_on_crash() also leaves that interrupt enabled
when it tears down the CE pipes for a firmware recovery. The recovery
then starts the hif again, and ath11k_pcic_start() enables the interrupt
of every CE, which for the wake CE is an enable_irq() at depth 0:
"Unbalanced enable for IRQ" with a WARN on each recovery. Meanwhile the
wake CE interrupt stays enabled and its tasklet is not killed while
ath11k_ce_cleanup_pipes() and ath11k_hal_srng_clear() tear down the
rings its handler services.

Keeping the wake CE armed is what a WoW suspend needs, not what the
device needs on every CE disable. Give the WoW suspend and resume their
own hif ops, which fall back to ce_irq_enable/disable, and use the
except-wake functions only there for WCN6750. Its ce_irq_enable/disable
become ath11k_pcic_ce_irqs_enable() and
ath11k_pcic_ce_irq_disable_sync(), as for PCI devices, so the disable of
a recovery covers every CE and pairs with the enable in
ath11k_pcic_start().

Fixes: d455e805de70 ("wifi: ath11k: rearrange IRQ enable/disable in reset path")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: WoW suspend and resume use hif ops of their own instead of reading
    ATH11K_FLAG_CRASH_FLUSH, which is set asynchronously; Fixes now
    d455e805de70, which added the CE IRQ disable of a recovery (Sashiko).

 drivers/net/wireless/ath/ath11k/ahb.c |  6 ++++--
 drivers/net/wireless/ath/ath11k/hif.h | 19 +++++++++++++++++++
 drivers/net/wireless/ath/ath11k/wow.c |  4 ++--
 3 files changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/ahb.c b/drivers/net/wireless/ath/ath11k/ahb.c
index 27d01411b6e9c..39505072072c4 100644
--- a/drivers/net/wireless/ath/ath11k/ahb.c
+++ b/drivers/net/wireless/ath/ath11k/ahb.c
@@ -828,8 +828,10 @@ static const struct ath11k_hif_ops ath11k_ahb_hif_ops_wcn6750 = {
 	.power_up = ath11k_ahb_power_up,
 	.suspend = ath11k_ahb_hif_suspend,
 	.resume = ath11k_ahb_hif_resume,
-	.ce_irq_enable = ath11k_pci_enable_ce_irqs_except_wake_irq,
-	.ce_irq_disable = ath11k_pci_disable_ce_irqs_except_wake_irq,
+	.ce_irq_enable = ath11k_pcic_ce_irqs_enable,
+	.ce_irq_disable = ath11k_pcic_ce_irq_disable_sync,
+	.wow_ce_irq_enable = ath11k_pci_enable_ce_irqs_except_wake_irq,
+	.wow_ce_irq_disable = ath11k_pci_disable_ce_irqs_except_wake_irq,
 };
 
 static int ath11k_core_get_rproc(struct ath11k_base *ab)
diff --git a/drivers/net/wireless/ath/ath11k/hif.h b/drivers/net/wireless/ath/ath11k/hif.h
index 017fed1b4bd15..77e6193bf1996 100644
--- a/drivers/net/wireless/ath/ath11k/hif.h
+++ b/drivers/net/wireless/ath/ath11k/hif.h
@@ -30,6 +30,8 @@ struct ath11k_hif_ops {
 				u32 *msi_addr_hi);
 	void (*ce_irq_enable)(struct ath11k_base *ab);
 	void (*ce_irq_disable)(struct ath11k_base *ab);
+	void (*wow_ce_irq_enable)(struct ath11k_base *ab);
+	void (*wow_ce_irq_disable)(struct ath11k_base *ab);
 	void (*get_ce_msi_idx)(struct ath11k_base *ab, u32 ce_id, u32 *msi_idx);
 	void (*coredump_download)(struct ath11k_base *ab);
 };
@@ -46,6 +48,23 @@ static inline void ath11k_hif_ce_irq_disable(struct ath11k_base *ab)
 		ab->hif.ops->ce_irq_disable(ab);
 }
 
+/* A WoW suspend keeps the CE that wakes the host armed on a bus that has one */
+static inline void ath11k_hif_wow_ce_irq_enable(struct ath11k_base *ab)
+{
+	if (ab->hif.ops->wow_ce_irq_enable)
+		ab->hif.ops->wow_ce_irq_enable(ab);
+	else
+		ath11k_hif_ce_irq_enable(ab);
+}
+
+static inline void ath11k_hif_wow_ce_irq_disable(struct ath11k_base *ab)
+{
+	if (ab->hif.ops->wow_ce_irq_disable)
+		ab->hif.ops->wow_ce_irq_disable(ab);
+	else
+		ath11k_hif_ce_irq_disable(ab);
+}
+
 static inline int ath11k_hif_start(struct ath11k_base *ab)
 {
 	return ab->hif.ops->start(ab);
diff --git a/drivers/net/wireless/ath/ath11k/wow.c b/drivers/net/wireless/ath/ath11k/wow.c
index d6c2725903cc3..04e7a1961fb8a 100644
--- a/drivers/net/wireless/ath/ath11k/wow.c
+++ b/drivers/net/wireless/ath/ath11k/wow.c
@@ -747,7 +747,7 @@ int ath11k_wow_op_suspend(struct ieee80211_hw *hw,
 	ath11k_dp_stop_shadow_timers(ar->ab);
 
 	ath11k_hif_irq_disable(ar->ab);
-	ath11k_hif_ce_irq_disable(ar->ab);
+	ath11k_hif_wow_ce_irq_disable(ar->ab);
 
 	ret = ath11k_hif_suspend(ar->ab);
 	if (ret) {
@@ -790,7 +790,7 @@ int ath11k_wow_op_resume(struct ieee80211_hw *hw)
 		goto exit;
 	}
 
-	ath11k_hif_ce_irq_enable(ar->ab);
+	ath11k_hif_wow_ce_irq_enable(ar->ab);
 	ath11k_hif_irq_enable(ar->ab);
 
 	ret = ath11k_dp_rx_pktlog_start(ar->ab);
-- 
2.53.0


