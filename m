Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CBE606A31D
	for <ath11k@archiver.kernel.org>; Sun, 13 Dec 2026 16:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=usxq54AY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBswV0qO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kxUppdsRdtO8PAeNK+O0+2lS9MeKqTQCKcJUL+LAsxQ=; b=usxq54AYawN27D
	w7UrjxFhwICja0huPx2X/LyKdoJyImgeUVcJJ1t4gZpH8f91oc5QGPFGeAD9+TUiXEcCg4qwoiJ++
	ZvKOOteaJ6j70Rk8ik2K6vCSH0P6QHpw5YIoDARv1oZLNzycyyCHNKDTb9RXAP5jxnFKzNIfT2KO0
	KpUWSBCFYCnbH1defSYE0rk4PHZj56hQMC+YxprLYsn2GXA+DSAhY1t3XUqjEAGdLUBfcr4MG5pTn
	ehF0HnSSsCvJu2XWzZr/4zdojXfNChBv9YDLzp09AVPwqlW922eAff8fX2FF6W4+G2gYBatKAdSnO
	jOSC82vM1LrpHWn++Rjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmBJ-00000005Hz5-06Ol;
	Sun, 13 Dec 2026 16:12:13 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmBG-00000005Hyl-0mSH
	for ath11k@lists.infradead.org;
	Sun, 13 Dec 2026 16:12:11 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so1674218a91.0
        for <ath11k@lists.infradead.org>; Sun, 13 Dec 2026 08:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797178329; x=1797783129; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kxUppdsRdtO8PAeNK+O0+2lS9MeKqTQCKcJUL+LAsxQ=;
        b=UBswV0qOYhSGXjSKXZRf1bKHQaiVG0HeG6GvU2RlAsNp65q/KGOH2odYmCCNTDNitC
         AW9KhiXGkAzIkixYkze33f9QL69iTeczSZsJfy1qrYRVzmKUQhSyKVk+4MYHOJTV1euW
         hqwkeTczaCayAfjYsMpdIPiTrJ8TpowgCYOfdl/pFr8fTfMd1UBRNtsEJ5rcQb+UuNCW
         w95gHI3hGS6nJfiP+z4icNNenIywCJIsf4BRvp14gaGQa4Kp0kKdlzdRoJ7m2xsh0rTH
         Pbr+4GmBy9c7zunntgVXEEuv8YSaE0kgXLQdA8RumcCj5Di91CLqg6BVXuWbgoOEF2KA
         w/8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797178329; x=1797783129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kxUppdsRdtO8PAeNK+O0+2lS9MeKqTQCKcJUL+LAsxQ=;
        b=OhjDay/LqKOOrMSZh8bjEH1TUbsZEz0C5EY+qZ/r7bhoknhI9nIpcBvFRR98nwydYV
         MDUEN91PoGFI7H4wuX+50xKK26CmwY/Y3ZuBAGQBS68yB0OBUq27QgaJejUQZscLSjc0
         tOwc2rAd+6SiAsAbHTWSxOTltUKlgCYcOeoaexz6yJlk1SrGmU00S6gKfFlanKuGuLJf
         pa9tLSWj/6eY/0Zp5ZQcw/6QGZVu/pv5b+2qK0kymUJDOEuPc0y3CgPM+4gxIgSc6UkH
         p2O3szQiDoEgMd4kaoW9K4/LhOzcnP10Qq6aZMTTa79K1qWIxyinrSWTclzQj0mH5RiA
         +7UA==
X-Forwarded-Encrypted: i=1; AL+hErEX8CriMjCvEMM2UEZowFN4CbykXvJS3UhvUSc4U54wLdNoL/WQf5RXukFhZkT8zhgEEdYNaU0=@lists.infradead.org
X-Gm-Message-State: AB4q+uHppuaIxeXz0vGYIY9NnLntnig2IMUEOFVRk0jopjfuLIaYUPN6
	WDfPM7O9OgArkuBJeQm7cym0wR4C92JZ8Dk0wYbFEYC92d9E4p6Q5OlK
X-Gm-Gg: AZFdTZf2fUnAJXOeYeP7ikRuVuNQnje/QrDO/Yqqjvg0+JBjtGediz63Ok5jBhpT+4K
	iKiGZTlXvT7iQQxehvngWO71iJMprplLNPkVGF+WdUudKHhYcPeHEt7mkhC7nlq4H7ZpGyQBnAW
	NCCXZiEhWGyCy5ZCP0RhJVsYqn0p3KOia49TIXg/0DX2hgx2NJQ7iTDiCluS3gLGBC6nfZ6w3J5
	wLKP6Ons61ByacV78+EmF60kVM8077YJ3WYil4/zB4TbiS5fedKfQlME0n6Z6xre+wF2LVQdpcu
	oPv9/ythdYstHxessAToPdYYlGBHCyWcVaczh+lvnoXrm2npPRXZlfTUlHuJbh+kYCXJFZGprLK
	JZ7vjMIQUZM61yDScJ6msrHsf684VnDCZPezHsAHTar3D1vqbti6EagRRleGcY07W5nfA5isOHZ
	eT9VHUnBcV1gIxxGpsu5frUdTb/XkdHnD3MlEHdnqHiW4V2vM1eC8LCI0NUWFRAj4fBCKbtyAuw
	AQYks9eQLUevLU3+8buy0OgBZA4V5TdwxO9f92oEGa94Yy5sESsdWUvWYdMiYhw8vMYEfY1hLxw
	tD7tB65HhS6vGZmlvMcGJKDJk77S27CrbV3hqKNC9fzhb42E5wTUk7qPnoqlhOm8Ejj/gelUJf9
	hJGZ7gHojKKZ9Sf/bqcsZvLThQlw=
X-Received: by 2002:a17:90b:390b:b0:3b7:e56e:49b3 with SMTP id 98e67ed59e1d1-3b8e06288femr3217286a91.25.1797178328915;
        Sun, 13 Dec 2026 08:12:08 -0800 (PST)
Received: from CHARIZARD.lan ([152.59.79.53])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d7b7dsm12774808a91.11.2026.12.13.08.12.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:12:08 -0800 (PST)
From: Sahil Bakshi <sahilbakshi2001@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Sahil Bakshi <sahilbakshi2001@gmail.com>
Subject: [PATCH v2] wifi: ath11k: allocate RXDMA monitor buffers lazily
Date: Sun, 13 Dec 2026 16:10:45 +0000
Message-ID: <20261213161045.5595-1-sahilbakshi2001@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213141136.5316-1-sahilbakshi2001@gmail.com>
References: <20261213141136.5316-1-sahilbakshi2001@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_081210_232132_343FB509 
X-CRM114-Status: GOOD (  15.03  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When rxdma1_enable is set, ath11k_dp_rxdma_pdev_buf_setup() eagerly
populates rxdma_mon_buf_ring with DP_RXDMA_MONITOR_BUF_RING_SIZE (4096)
RX skbs at pdev initialization, pinning host memory even when no monitor
interface is active.

Defer populating rxdma_mon_buf_ring until monitor mode is started via
ath11k_dp_tx_htt_monitor_mode_ring_config(), before enabling full monitor
mode or configuring the HTT monitor RX filter. If the ring already holds
buffers (e.g. monitor stop followed by restart), reuse the existing
buffers. Once populated, buffers remain in the ring until pdev teardown
in ath11k_dp_rx_pdev_free() so stopping monitor mode does not race with
NAPI/DMA or desynchronize the LMAC SRNG pointers.

Signed-off-by: Sahil Bakshi <sahilbakshi2001@gmail.com>
---
Changes in v2:
- Drop the unreachable ATH11K_FLAG_MONITOR_STARTED check and
  rxdma_mon_buf_ring setup block in ath11k_dp_rxdma_pdev_buf_setup(), as
  ATH11K_FLAG_MONITOR_STARTED starts cleared and is explicitly cleared by
  ath11k_core_pre_reconfigure_recovery() before pdev reallocation.

Tested on OpenWrt (backports-7.2, Linux 6.18.67) on a 512 MiB dual-radio
JioRouter AX6000 JIDU6411 (IPQ9574 AHB 2.4 GHz WLAN.HK.2.9.0.1-01890 +
QCN9074 hw1.0 PCIe 5 GHz fw 0x290b8862, FW memory mode 2):
- Saves ~36.8 MB idle MemAvailable (161,696 kB -> 198,492 kB) when no
  monitor interface is active.
- Verified monitor start -> stop -> restart capture cycles on both
  radios (including QCN9074 full_monitor_mode) with 0 RXDMA overflows in
  soc_dp_stats and clean dmesg.
 drivers/net/wireless/ath/ath11k/dp_rx.c | 33 +++++++++++++++++++++----
 drivers/net/wireless/ath/ath11k/dp_rx.h |  1 +
 drivers/net/wireless/ath/ath11k/dp_tx.c |  7 ++++++
 3 files changed, 36 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b34..de81455a5 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -492,6 +492,34 @@ static int ath11k_dp_rxdma_ring_buf_setup(struct ath11k *ar,
 	return 0;
 }
 
+int ath11k_dp_rxdma_mon_buf_ring_setup(struct ath11k *ar)
+{
+	struct dp_rxdma_ring *rx_ring = &ar->dp.rxdma_mon_buf_ring;
+	bool empty;
+	int ret;
+
+	if (!ar->ab->hw_params.rxdma1_enable)
+		return 0;
+
+	spin_lock_bh(&rx_ring->idr_lock);
+	empty = idr_is_empty(&rx_ring->bufs_idr);
+	spin_unlock_bh(&rx_ring->idr_lock);
+
+	if (!empty)
+		return 0;
+
+	ret = ath11k_dp_rxdma_ring_buf_setup(ar, rx_ring,
+					     HAL_RXDMA_MONITOR_BUF);
+	if (ret)
+		return ret;
+
+	spin_lock_bh(&rx_ring->idr_lock);
+	empty = idr_is_empty(&rx_ring->bufs_idr);
+	spin_unlock_bh(&rx_ring->idr_lock);
+
+	return empty ? -ENOMEM : 0;
+}
+
 static int ath11k_dp_rxdma_pdev_buf_setup(struct ath11k *ar)
 {
 	struct ath11k_pdev_dp *dp = &ar->dp;
@@ -501,11 +529,6 @@ static int ath11k_dp_rxdma_pdev_buf_setup(struct ath11k *ar)
 
 	ath11k_dp_rxdma_ring_buf_setup(ar, rx_ring, HAL_RXDMA_BUF);
 
-	if (ar->ab->hw_params.rxdma1_enable) {
-		rx_ring = &dp->rxdma_mon_buf_ring;
-		ath11k_dp_rxdma_ring_buf_setup(ar, rx_ring, HAL_RXDMA_MONITOR_BUF);
-	}
-
 	for (i = 0; i < ab->hw_params.num_rxdma_per_pdev; i++) {
 		rx_ring = &dp->rx_mon_status_refill_ring[i];
 		ath11k_dp_rxdma_ring_buf_setup(ar, rx_ring, HAL_RXDMA_MONITOR_STATUS);
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.h b/drivers/net/wireless/ath/ath11k/dp_rx.h
index f69d9301e..1f84e40ef 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.h
@@ -91,6 +91,7 @@ int ath11k_dp_rx_mon_status_bufs_replenish(struct ath11k_base *ab, int mac_id,
 					   enum hal_rx_buf_return_buf_manager mgr);
 int ath11k_dp_rx_pdev_mon_detach(struct ath11k *ar);
 int ath11k_dp_rx_pdev_mon_attach(struct ath11k *ar);
+int ath11k_dp_rxdma_mon_buf_ring_setup(struct ath11k *ar);
 int ath11k_peer_rx_frag_setup(struct ath11k *ar, const u8 *peer_mac, int vdev_id);
 
 int ath11k_dp_rx_pktlog_start(struct ath11k_base *ab);
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cac970c92..757916159 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -6,6 +6,7 @@
 
 #include "core.h"
 #include "dp_tx.h"
+#include "dp_rx.h"
 #include "debug.h"
 #include "debugfs_sta.h"
 #include "hw.h"
@@ -1191,6 +1192,12 @@ int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset)
 	struct htt_rx_ring_tlv_filter tlv_filter = {};
 	int ret = 0, ring_id = 0, i;
 
+	if (!reset && ab->hw_params.rxdma1_enable) {
+		ret = ath11k_dp_rxdma_mon_buf_ring_setup(ar);
+		if (ret)
+			return ret;
+	}
+
 	if (ab->hw_params.full_monitor_mode) {
 		ret = ath11k_dp_tx_htt_rx_full_mon_setup(ab,
 							 dp->mac_id, !reset);

base-commit: 3b39391ba07d70fe9ad7143d6fd42ccc40e95325
-- 
2.53.0


