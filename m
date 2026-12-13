Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629DA606A31D
	for <ath11k@archiver.kernel.org>; Sun, 13 Dec 2026 14:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FhclPLJZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7fpkmoC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KYWOu1CvqS+cRO03TkJuBYF5W+B4nsadYlC4JPFpZV4=; b=FhclPLJZwyVmsTy2cqJDZJdZA7
	5nYeCSebiTxrpKZb2HWgTP3yrun70PW2ZXqSD3TeO3ktT7PtQCYSFRXPj5+qSG+bTNaOyUVooRGh7
	V0ZlrJIVYW7E3LGOBZ49WnTlwOG/E607z3F2eT4bbJsyMLcrNfW+vKJzavmbyui6BPtBW8HML9cSo
	MLbaQN9fiM0nkTeYvT8hbVfIjMBrlg2SYIfoMNLXZMeEQaFJnpeMmvyez1vT+kZG237jNfzk9CCY6
	vP/oAIRDnHUA4dGIuLmUQJB10+zXFQnYbA4s43KRmzHU/WD8KEjc7BXrwDAMEdCucKvbcD1aCWxmL
	kAGJOpZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckKU-000000054o7-0shY;
	Sun, 13 Dec 2026 14:13:34 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckKP-000000054mt-3DN5
	for ath11k@lists.infradead.org;
	Sun, 13 Dec 2026 14:13:32 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38747f42472so3807669eec.0
        for <ath11k@lists.infradead.org>; Sun, 13 Dec 2026 06:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797171209; x=1797776009; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KYWOu1CvqS+cRO03TkJuBYF5W+B4nsadYlC4JPFpZV4=;
        b=s7fpkmoC271vhGWMjbDgH3dC3h/SBKqNTOVbKaeybKEgyYdaVLfYnR6ZJGyUBz4386
         6Gq5v6OBHBnAZusW9ObNZMqUqij5oyNtUUYrQdLsA01fbKY/vEXK+G2dq+xpFqsRf9v/
         V2MITGom5OSulh+eMTHVZg9z468b2UAAU3x+KYq//Ar4i/DEC9ZXjeVAuph97Nz+yk8V
         M02v1NthpK0IDSq9MMAA+zzg8rYU3BkjEB/zsSabSMbhCglTUlPGmUk7ZVEzRS12p25m
         ZZbKAJ0mBg8B48+9Z7Ja/ceRGpLIVcZrlCyvlcOiimXJ40HN9N831J1/zhUD0AojTpiW
         6gbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797171209; x=1797776009;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KYWOu1CvqS+cRO03TkJuBYF5W+B4nsadYlC4JPFpZV4=;
        b=rU+YU8hYyV3H1Fnm5ILXEb/iQmEYgR08thgQK6VZ29FHs7Sn8w+M5zWfW+lWYA+qKl
         tZoabky4n8z5SSPRH8wjUUP8UyONyTMMJRMuHeAoYhXQTurvI/zTjiiGqHw8CvMd0u+9
         cZZVF4tsfqkv9dbofc9FPSM3HO0xw3cxSMBNtSUsDOsLjmfyuQ2jxvx8ddC+1z9geZat
         ELfC/xVnMdz5FQt3H4dCwTazGP4AgdsgLUOJ1jBeXYxUfEs7JLMzhVR5WKzcDugPIaJJ
         Lfgo6hApBahFWNKRES0JvESpWEBBPXf8SpPghyhaiIK77fri4dd+FaboPo6oIgicfy5Q
         TH3Q==
X-Forwarded-Encrypted: i=1; AL+hErF5HMWtRxfBqi0pRZILjKY0dPfykwhLcTOY/kPNSb+vwkPrh3Wm2pzyLgTweAX4c2m+vnUBY9E=@lists.infradead.org
X-Gm-Message-State: AB4q+uHGeoHO5L41azt88YCe1a82MJOkmrKz8Y6ly8TeMGawCWKmxJOt
	dJPDi2mgZnwxZp4d41kLa4zHVfx1Y2qGGaQO7lLXVfFnJ23GK1rJ4oge
X-Gm-Gg: AZFdTZcIuSvHoVRNPp2Q66urSXZpq2kCYezmaZbk951MnWonDw7xvCBnWw4q22TpN98
	jGfrgb2oP2943j6z5l9v+Prn2fvfUE+U/ZRbSwYAGsXM65uHktkHXfYu2YdOW5DSIucBUG5oJTF
	L6JMAkErwcKedxYmGi0wfURBFVPibeAjf+1rFGX3mxXcT2UUJQq5OJWpRdlZtZES+UTbfOSAYRQ
	DHWa4/oK09ZJ+GULsQDiI8weXQtyQGvVbgqRraHFWsS58VMzGlN+bMITmSYZrXM4g32qEVZPCsK
	lUWVqR5r2IwWnhGr9XA4ZXER9j5urLa/JU480ImFutthd9TIX3sAsMUCBUqHfv4SwJOvagr85Rm
	19zQRYfKKuk6hmbRHUmwJR5TMUu2gDRARWtUiQJYxqmk1H1qTexk2GJvk+kM8Z49ZyV9VSAb0WL
	aInclL0N+BI5zasH9JxSGBFeL3YRnC5POm5u2tgSn5IusFGcysU9x9L0oImApyXFXtOVHiXX79p
	wdqMvcJOonM8S+EndClsgQOhot1xNeGwhBT9fBnAn6LBaKAiim9kEL7pJrhQesNEac2LUyUSUUa
	9k3YIt/RXdF1YvFxAiI6UHhw2QWKRDH4/BOQjMSmXxbyjOYoUTjvFzSagxET2lDS3RFdLHnEkTV
	WnTx6yectXibzoSyVvSdyITl5fho=
X-Received: by 2002:a05:7300:7496:b0:389:a992:beeb with SMTP id 5a478bee46e88-389fc948884mr4710290eec.14.1797171208666;
        Sun, 13 Dec 2026 06:13:28 -0800 (PST)
Received: from CHARIZARD.lan ([152.59.79.53])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm20395146eec.3.2026.12.13.06.13.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:13:28 -0800 (PST)
From: Sahil Bakshi <sahilbakshi2001@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Sahil Bakshi <sahilbakshi2001@gmail.com>
Subject: [PATCH] wifi: ath11k: allocate RXDMA monitor buffers lazily
Date: Sun, 13 Dec 2026 14:11:36 +0000
Message-ID: <20261213141136.5316-1-sahilbakshi2001@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_061329_806693_7AAA0E7C 
X-CRM114-Status: GOOD (  12.96  )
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
buffers (e.g. monitor stop followed by restart) or monitor mode was
already active during setup, reuse the existing buffers. Once populated,
buffers remain in the ring until pdev teardown in
ath11k_dp_rx_pdev_free() so stopping monitor mode does not race with
NAPI/DMA or desynchronize the LMAC SRNG pointers.

Signed-off-by: Sahil Bakshi <sahilbakshi2001@gmail.com>
---
Tested on OpenWrt (backports-7.2, Linux 6.18.67) on a 512 MiB dual-radio
JioRouter AX6000 JIDU6411 (IPQ9574 AHB 2.4 GHz WLAN.HK.2.9.0.1-01890 +
QCN9074 hw1.0 PCIe 5 GHz fw 0x290b8862, FW memory mode 2):
- Saves ~36.8 MB idle MemAvailable (161,696 kB -> 198,492 kB) when no
  monitor interface is active.
- Verified monitor start -> stop -> restart capture cycles on both
  radios (including QCN9074 full_monitor_mode) with 0 RXDMA overflows in
  soc_dp_stats and clean dmesg.
 drivers/net/wireless/ath/ath11k/dp_rx.c | 31 ++++++++++++++++++++++++-
 drivers/net/wireless/ath/ath11k/dp_rx.h |  1 +
 drivers/net/wireless/ath/ath11k/dp_tx.c |  7 ++++++
 3 files changed, 38 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b34..3dc2d9a70 100644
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
@@ -501,7 +529,8 @@ static int ath11k_dp_rxdma_pdev_buf_setup(struct ath11k *ar)
 
 	ath11k_dp_rxdma_ring_buf_setup(ar, rx_ring, HAL_RXDMA_BUF);
 
-	if (ar->ab->hw_params.rxdma1_enable) {
+	if (ar->ab->hw_params.rxdma1_enable &&
+	    test_bit(ATH11K_FLAG_MONITOR_STARTED, &ar->monitor_flags)) {
 		rx_ring = &dp->rxdma_mon_buf_ring;
 		ath11k_dp_rxdma_ring_buf_setup(ar, rx_ring, HAL_RXDMA_MONITOR_BUF);
 	}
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


