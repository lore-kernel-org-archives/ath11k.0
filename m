Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D83606A31A
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 17:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nnvl1Qw/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LlL5hV6Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=K6klSwTDyO9sDpV9jwFSwm/lGs1Z6UdWq6Nx0nmfYeI=; b=nnvl1Qw/muNZcY3betF8fhfvN3
	8yJL1I1P367xl441Gux8lFM579BVvbl/E1x7zTRtov1qPtJK+sARBiD7//H9NppywuYZ68Hvr2o+/
	9nh1J6vBtZBkBX+psEllPcG09K35Sbt0ly4Y2AR4Q6p/g0r1gYGeThWscc9K0Wq+zPffXRh2N52JV
	HbcoJPW+1UaCGDi0MujoYU4cnN/a8rilH67VGg0HPwZ2i59KzOxRdBbXpiz2iJE7/zmtU32hR3UdO
	kRc/AsrMERT5EQpGf/AFIZ//zQCN4wmocAgrL69tWpNWda0CyVUNoXPXhKsu6wsXJpcB+z7MvUrPQ
	PFYyRdYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ7V-0000000Duh8-0Ri6;
	Wed, 23 Dec 2026 17:27:21 +0000
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ7P-0000000Duem-2fSF
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 17:27:20 +0000
Received: by mail-pf1-x432.google.com with SMTP id d2e1a72fcca58-8e62bd929acso1018448b3a.1
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 09:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798046833; x=1798651633; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K6klSwTDyO9sDpV9jwFSwm/lGs1Z6UdWq6Nx0nmfYeI=;
        b=LlL5hV6YJxv5Q1Uu06qmpoV8wMFlBapkk8gLTZcLdWywGky00xRc2k/kByXf0FFB8Z
         ODPxYlPfIRdtp/U7EkhGNJmKol++gwmok0abEo36wmwUlvSXaAA5UvHAL6a8yber6xpU
         WK9sGs/8S2EzW70gQf9E1Hwtw8XIu7sctScW8wFadjqTC2pHSS3hQafR1N5a1L3vIJBC
         kN7jFF7bxkOTMeJtDERtML2Rydzd62YdXsD8btrm+LMAq2rG0JKOjtafT65asrXfIDq1
         REANbfoL+oYJWzPYfAjmqbiOJxrCO8D+wVeHsfr4AMHJp8nZ0h5mA2PjUsISAgLfOMqf
         BhSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046833; x=1798651633;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K6klSwTDyO9sDpV9jwFSwm/lGs1Z6UdWq6Nx0nmfYeI=;
        b=hRcDoELYkdPm5RR0MEnUmT+mq2TwnFRJlbrHsh3Ypt7VTQbsWsrQJxSANk23v4iIbd
         nQ84UNW2zOGyKRoQzG77/tgitFLmIdVZMlFTFgBwdpHbsTMN0uWV4FbyO3UU7+O7BkUO
         w7bvm53dAaQCh3DIeT1yJfFblYGYz1OfrCs4duEHDB0CXktqV4CghnlYB9k44ADadQkK
         JupI0M7hLxmsuxEQqunYCWt0LvDk4+HT51uYgaC+t64Od8CX2pP4IAUfAZdZA0JIPF+N
         omSJbcKjged0ZYolbsZItyH/GGgLegIt9NuYfzlIbJNuHFGuyuGSoEp/FHYZxH/KGo63
         GNuw==
X-Forwarded-Encrypted: i=1; AL+hErH46y6jkX2DQiIc0BGwhp+06o2bPSwY0GfxlZ3ylOSACj48yJs1jn/br0KcpBvtHNge63F+UWA=@lists.infradead.org
X-Gm-Message-State: AB4q+uGLOkVLTiXKZcTO4qZrVIEJkb8hQZFezUZ/FsGwUZeE73yT9kYl
	8qAiTfes+qUOrSEC2bUtq2L0PzuveVUWVb53v3Iirr/ZTu93IoSmNXmS
X-Gm-Gg: AZFdTZe/thTzvOpZ1X4PmHi/y8BmUv0zZzEOtm/3VbacMDJ3a2ENoXHgglxYsAXQxGt
	yNa6UQfkJZzJNHYKMY1NqcqZbtZPiGriJzt5v9X0J7JvLJSfG+yP2+UmxvwYNhAgrQEXmuVTXKD
	ey8cSMgEe3+HkadxOemYKCiA+XMcS30nxHiiaJaHOTeD6sVXO3SN95mKaV0hE5X+fY0iErP0HMi
	lA9/K34SFjzgV3DFTzzsIZ0SZZAGiLZsKvQJm3czccQYMaCwpdGPKzQodQgyedLnKaoHyPTdu9R
	MvH1HOlwmbD+17D31ulHW7AiTu0nAqLsd6ijeDtaenDjAF5fGu1pDHstIkyaX0MVGiYDVLFvO4K
	57WBUSEMxXeR1H7+cRLpG3udooa4lBwbLJRMr7IPulQ/jW2+yUg77qV5HxCmj2qMe1vsBxKGf5q
	+1nnr0PK4Eg90ntGAnoxKn3SlyoUV5fcMVSFqwsOk+ktIw22unKFA5M5wooZA92wGCmeOMDeeLo
	hfLA28aIgynCZQVniYk9pPaWdOabHS8nSsBqGnyYuZzwluis5mgfTT7ArbwxIziEhHjAwrjeIgH
	bh0QDbFu7ZgBwMSnbBU6oSGs3eXRZ8U+ZBvg8WT1Zo23BoC1k5isRSQ8HRWdkuws0uVH1qQQwvr
	mjgXl8is4bpMf7eNsDDzlTiFCR4CSUStkgNxYbiUwQ3vMKVU2cA==
X-Received: by 2002:a17:90b:5590:b0:3bb:7b71:4f9 with SMTP id 98e67ed59e1d1-3bbbaeb5c2fmr5954148a91.2.1798046832187;
        Wed, 23 Dec 2026 09:27:12 -0800 (PST)
Received: from CHARIZARD.lan ([152.59.81.180])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm18067818a91.14.2026.12.23.09.27.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:27:11 -0800 (PST)
From: Sahil Bakshi <sahilbakshi2001@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Sahil Bakshi <sahilbakshi2001@gmail.com>
Subject: [PATCH] wifi: ath11k: scale DP rings on low-memory systems
Date: Wed, 23 Dec 2026 17:24:53 +0000
Message-ID: <20261223172453.1577-1-sahilbakshi2001@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_092715_746535_B2B49523 
X-CRM114-Status: GOOD (  17.22  )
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

ath11k sizes its datapath rings for >= 1 GB platforms: three 32768-entry
TX completion rings (both DMA rings and kmalloc-backed tx_status
arrays), a 4096-entry RXDMA refill ring, a 1024-entry monitor status
ring, and four 2048-entry REO destination rings per chip. On 512 MB
devices, these enterprise-sized rings and their backed RX skb pools
consume ~27-31 MB of RAM per dual-radio system.

Select a datapath ring profile in ath11k_dp_alloc() from totalram_pages():
- > 512 MiB: keep the default ring sizes unchanged.
- <= 512 MiB: shrink tx_comp_ring_size (32768 -> 8192), reo_dst_ring_size
  (2048 -> 1024), rxdma_buf_ring_size (4096 -> 2048), and
  rxdma_mon_status_ring_size (1024 -> 256).

Gating on totalram_pages() avoids coupling to downstream DT properties
and leaves high-RAM systems unaffected even on targets whose fw_mem_mode
defaults to 1 or 2 (such as QCN9074).

Signed-off-by: Sahil Bakshi <sahilbakshi2001@gmail.com>
---
Tested on OpenWrt (backports-7.2, Linux 6.18.67) on a 512 MiB dual-radio
JioRouter AX6000 JIDU6411 (IPQ9574 AHB 2.4 GHz WLAN.HK.2.9.0.1-01890 +
QCN9074 hw1.0 PCIe 5 GHz fw 0x290b8862, FW memory mode 2):
- MemAvailable: 198,492 kB -> 225,588 kB (+27,096 kB)
- MemFree: 201,900 kB -> 229,004 kB (+27,104 kB)
- Order-10 free: 45 -> 52 (+7)
- Sustained 30s iperf3 over 5 GHz 160 MHz: 1,892 Mbits/sec TCP UL (0
  retransmits), 1,604 Mbits/sec TCP DL (6 retransmits), 1,901 Mbits/sec
  UDP UL (0.082 ms jitter), 1,109 Mbits/sec UDP DL (0.025 ms jitter,
  0.0081% loss); 0 RXDMA overflows, 0 HAL REO errors, 0 TCL ring full
  failures in soc_dp_stats, and clean dmesg.
 drivers/net/wireless/ath/ath11k/dp.c    | 33 ++++++++++++++++++++++---
 drivers/net/wireless/ath/ath11k/dp.h    | 16 ++++++++++--
 drivers/net/wireless/ath/ath11k/dp_rx.c |  6 ++---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 12 ++++-----
 4 files changed, 53 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.c b/drivers/net/wireless/ath/ath11k/dp.c
index be65d73b9..60e38e4a4 100644
--- a/drivers/net/wireless/ath/ath11k/dp.c
+++ b/drivers/net/wireless/ath/ath11k/dp.c
@@ -5,6 +5,8 @@
  */
 
 #include <linux/export.h>
+#include <linux/mm.h>
+#include <linux/sizes.h>
 #include "core.h"
 #include "dp_tx.h"
 #include "hal_tx.h"
@@ -13,6 +15,28 @@
 #include "dp_rx.h"
 #include "peer.h"
 
+static const struct ath11k_dp_profile ath11k_dp_profile_default = {
+	.tx_comp_ring_size = DP_TX_COMP_RING_SIZE,
+	.reo_dst_ring_size = DP_REO_DST_RING_SIZE,
+	.rxdma_buf_ring_size = DP_RXDMA_BUF_RING_SIZE,
+	.rxdma_mon_status_ring_size = DP_RXDMA_MON_STATUS_RING_SIZE,
+};
+
+static const struct ath11k_dp_profile ath11k_dp_profile_low_mem = {
+	.tx_comp_ring_size = DP_TX_COMP_RING_SIZE_LOW_MEM,
+	.reo_dst_ring_size = DP_REO_DST_RING_SIZE_LOW_MEM,
+	.rxdma_buf_ring_size = DP_RXDMA_BUF_RING_SIZE_LOW_MEM,
+	.rxdma_mon_status_ring_size = DP_RXDMA_MON_STATUS_RING_SIZE_LOW_MEM,
+};
+
+static const struct ath11k_dp_profile *ath11k_dp_get_profile(void)
+{
+	if (totalram_pages() <= (SZ_512M >> PAGE_SHIFT))
+		return &ath11k_dp_profile_low_mem;
+
+	return &ath11k_dp_profile_default;
+}
+
 static void ath11k_dp_htt_htc_tx_complete(struct ath11k_base *ab,
 					  struct sk_buff *skb)
 {
@@ -414,7 +438,7 @@ static int ath11k_dp_srng_common_setup(struct ath11k_base *ab)
 
 		ret = ath11k_dp_srng_setup(ab, &dp->tx_ring[i].tcl_comp_ring,
 					   HAL_WBM2SW_RELEASE, wbm_num, 0,
-					   DP_TX_COMP_RING_SIZE);
+					   dp->profile->tx_comp_ring_size);
 		if (ret) {
 			ath11k_warn(ab, "failed to set up tcl_comp ring (%d) :%d\n",
 				    i, ret);
@@ -1057,6 +1081,9 @@ int ath11k_dp_alloc(struct ath11k_base *ab)
 	int i;
 
 	dp->ab = ab;
+	dp->profile = ath11k_dp_get_profile();
+	BUILD_BUG_ON(!is_power_of_2(DP_TX_COMP_RING_SIZE));
+	BUILD_BUG_ON(!is_power_of_2(DP_TX_COMP_RING_SIZE_LOW_MEM));
 
 	INIT_LIST_HEAD(&dp->reo_cmd_list);
 	INIT_LIST_HEAD(&dp->reo_cmd_cache_flush_list);
@@ -1084,7 +1111,7 @@ int ath11k_dp_alloc(struct ath11k_base *ab)
 	if (ret)
 		goto fail_link_desc_cleanup;
 
-	size = sizeof(struct hal_wbm_release_ring) * DP_TX_COMP_RING_SIZE;
+	size = sizeof(struct hal_wbm_release_ring) * dp->profile->tx_comp_ring_size;
 
 	for (i = 0; i < ab->hw_params.hal_params->num_tx_rings; i++) {
 		idr_init(&dp->tx_ring[i].txbuf_idr);
@@ -1092,7 +1119,7 @@ int ath11k_dp_alloc(struct ath11k_base *ab)
 		dp->tx_ring[i].tcl_data_ring_id = i;
 
 		dp->tx_ring[i].tx_status_head = 0;
-		dp->tx_ring[i].tx_status_tail = DP_TX_COMP_RING_SIZE - 1;
+		dp->tx_ring[i].tx_status_tail = dp->profile->tx_comp_ring_size - 1;
 		dp->tx_ring[i].tx_status = kmalloc(size, GFP_KERNEL);
 		if (!dp->tx_ring[i].tx_status) {
 			ret = -ENOMEM;
diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 84f66839f..e5131a84a 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -78,7 +78,8 @@ struct dp_rxdma_ring {
 	int bufs_max;
 };
 
-#define ATH11K_TX_COMPL_NEXT(x)	(((x) + 1) % DP_TX_COMP_RING_SIZE)
+#define ATH11K_TX_COMPL_NEXT(ab, x)	\
+	(((x) + 1) & ((ab)->dp.profile->tx_comp_ring_size - 1))
 
 struct dp_tx_ring {
 	u8 tcl_data_ring_id;
@@ -206,20 +207,23 @@ struct ath11k_pdev_dp {
 #define DP_TCL_DATA_RING_SIZE		512
 #define DP_TCL_DATA_RING_SIZE_WCN6750	2048
 #define DP_TX_COMP_RING_SIZE		32768
-#define DP_TX_IDR_SIZE			DP_TX_COMP_RING_SIZE
+#define DP_TX_COMP_RING_SIZE_LOW_MEM	8192
 #define DP_TCL_CMD_RING_SIZE		32
 #define DP_TCL_STATUS_RING_SIZE		32
 #define DP_REO_DST_RING_MAX		4
 #define DP_REO_DST_RING_SIZE		2048
+#define DP_REO_DST_RING_SIZE_LOW_MEM	1024
 #define DP_REO_REINJECT_RING_SIZE	32
 #define DP_RX_RELEASE_RING_SIZE		1024
 #define DP_REO_EXCEPTION_RING_SIZE	128
 #define DP_REO_CMD_RING_SIZE		256
 #define DP_REO_STATUS_RING_SIZE		2048
 #define DP_RXDMA_BUF_RING_SIZE		4096
+#define DP_RXDMA_BUF_RING_SIZE_LOW_MEM	2048
 #define DP_RXDMA_REFILL_RING_SIZE	2048
 #define DP_RXDMA_ERR_DST_RING_SIZE	1024
 #define DP_RXDMA_MON_STATUS_RING_SIZE	1024
+#define DP_RXDMA_MON_STATUS_RING_SIZE_LOW_MEM 256
 #define DP_RXDMA_MONITOR_BUF_RING_SIZE	4096
 #define DP_RXDMA_MONITOR_DST_RING_SIZE	2048
 #define DP_RXDMA_MONITOR_DESC_RING_SIZE	4096
@@ -254,8 +258,16 @@ struct ath11k_hp_update_timer {
 	struct ath11k_base *ab;
 };
 
+struct ath11k_dp_profile {
+	u32 tx_comp_ring_size;
+	u32 reo_dst_ring_size;
+	u32 rxdma_buf_ring_size;
+	u32 rxdma_mon_status_ring_size;
+};
+
 struct ath11k_dp {
 	struct ath11k_base *ab;
+	const struct ath11k_dp_profile *profile;
 	enum ath11k_htc_ep_id eid;
 	struct completion htt_tgt_version_received;
 	u8 htt_tgt_ver_major;
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b34..6166923ce 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -552,7 +552,7 @@ int ath11k_dp_pdev_reo_setup(struct ath11k_base *ab)
 	for (i = 0; i < DP_REO_DST_RING_MAX; i++) {
 		ret = ath11k_dp_srng_setup(ab, &dp->reo_dst_ring[i],
 					   HAL_REO_DST, i, 0,
-					   DP_REO_DST_RING_SIZE);
+					   dp->profile->reo_dst_ring_size);
 		if (ret) {
 			ath11k_warn(ab, "failed to setup reo_dst_ring\n");
 			goto err_reo_cleanup;
@@ -578,7 +578,7 @@ static int ath11k_dp_rx_pdev_srng_alloc(struct ath11k *ar)
 	ret = ath11k_dp_srng_setup(ar->ab,
 				   &dp->rx_refill_buf_ring.refill_buf_ring,
 				   HAL_RXDMA_BUF, 0,
-				   dp->mac_id, DP_RXDMA_BUF_RING_SIZE);
+				   dp->mac_id, ab->dp.profile->rxdma_buf_ring_size);
 	if (ret) {
 		ath11k_warn(ar->ab, "failed to setup rx_refill_buf_ring\n");
 		return ret;
@@ -613,7 +613,7 @@ static int ath11k_dp_rx_pdev_srng_alloc(struct ath11k *ar)
 		ret = ath11k_dp_srng_setup(ar->ab,
 					   srng,
 					   HAL_RXDMA_MONITOR_STATUS, 0, dp->mac_id + i,
-					   DP_RXDMA_MON_STATUS_RING_SIZE);
+					   ab->dp.profile->rxdma_mon_status_ring_size);
 		if (ret) {
 			ath11k_warn(ar->ab,
 				    "failed to setup rx_mon_status_refill_ring %d\n", i);
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cac970c92..e8dc8f6b9 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -122,7 +122,7 @@ tcl_ring_sel:
 
 	spin_lock_bh(&tx_ring->tx_idr_lock);
 	ret = idr_alloc(&tx_ring->txbuf_idr, skb, 0,
-			DP_TX_IDR_SIZE - 1, GFP_ATOMIC);
+			dp->profile->tx_comp_ring_size - 1, GFP_ATOMIC);
 	spin_unlock_bh(&tx_ring->tx_idr_lock);
 
 	if (unlikely(ret < 0)) {
@@ -701,17 +701,17 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 
 	ath11k_hal_srng_access_begin(ab, status_ring);
 
-	while ((ATH11K_TX_COMPL_NEXT(tx_ring->tx_status_head) !=
+	while ((ATH11K_TX_COMPL_NEXT(ab, tx_ring->tx_status_head) !=
 		tx_ring->tx_status_tail) &&
 	       (desc = ath11k_hal_srng_dst_get_next_entry(ab, status_ring))) {
 		memcpy(&tx_ring->tx_status[tx_ring->tx_status_head],
 		       desc, sizeof(struct hal_wbm_release_ring));
 		tx_ring->tx_status_head =
-			ATH11K_TX_COMPL_NEXT(tx_ring->tx_status_head);
+			ATH11K_TX_COMPL_NEXT(ab, tx_ring->tx_status_head);
 	}
 
 	if (unlikely((ath11k_hal_srng_dst_peek(ab, status_ring) != NULL) &&
-		     (ATH11K_TX_COMPL_NEXT(tx_ring->tx_status_head) ==
+		     (ATH11K_TX_COMPL_NEXT(ab, tx_ring->tx_status_head) ==
 		      tx_ring->tx_status_tail))) {
 		/* TODO: Process pending tx_status messages when kfifo_is_full() */
 		ath11k_warn(ab, "Unable to process some of the tx_status ring desc because status_fifo is full\n");
@@ -721,12 +721,12 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 
 	spin_unlock_bh(&status_ring->lock);
 
-	while (ATH11K_TX_COMPL_NEXT(tx_ring->tx_status_tail) != tx_ring->tx_status_head) {
+	while (ATH11K_TX_COMPL_NEXT(ab, tx_ring->tx_status_tail) != tx_ring->tx_status_head) {
 		struct hal_wbm_release_ring *tx_status;
 		u32 desc_id;
 
 		tx_ring->tx_status_tail =
-			ATH11K_TX_COMPL_NEXT(tx_ring->tx_status_tail);
+			ATH11K_TX_COMPL_NEXT(ab, tx_ring->tx_status_tail);
 		tx_status = &tx_ring->tx_status[tx_ring->tx_status_tail];
 		ath11k_dp_tx_status_parse(ab, tx_status, &ts);
 
-- 
2.53.0


