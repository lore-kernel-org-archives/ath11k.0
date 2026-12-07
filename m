Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE57606A691
	for <ath11k@archiver.kernel.org>; Mon,  7 Dec 2026 07:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lq+IC1eX;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=IXsaetbW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n0j2W39ZdpvRfrca9Xpicl2XhUV1sv8QgGqv/fi2w1E=; b=lq+IC1eX0cu92v
	W0h+5y1Hwtp5Y9Zjsw+l84P1QDUAH7GUI7Mvwh3iWsm4X7CxI4O2E8MPBsWJahj8cjBNnckWZeu0S
	O3zhzhXPFYRsLoaMu0BvVQb9aRz9ucyiuEo3iR5CK0dUsHDGXPGabzzbjFX+/NFY7uGsCMcqyLGtR
	ViyAHVs3vpmzL9/MsGCeaR+7U10iq3AKdEPjfeEclwIbOysiCE5PgZ6VghKyK0JCAY0mbOkmZz5VJ
	v2GKLeTYmJMMgmMWY3fmBkFDTF0JJdINwTtEnk3awgNWSTSXpmhf6wn4V42PAb0+SizwUx70cyW1X
	QdDy/WeHm7C+5YOILPfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT8i-00000004mPY-1ln0;
	Mon, 07 Dec 2026 07:28:00 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT8f-00000004mNu-3FNi
	for ath11k@lists.infradead.org;
	Mon, 07 Dec 2026 07:27:59 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c55429585ecso187410466b.3
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 23:27:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628476; x=1797233276; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n0j2W39ZdpvRfrca9Xpicl2XhUV1sv8QgGqv/fi2w1E=;
        b=IXsaetbWrq9bM1hdg9BOIT18D3pgDWEXbxdDHtCQ1lCq7/uXnvElx4XmvvEyo3/+43
         B/0BVmmWUcYYic/R5gDX05SQhxz3W42r6KzS3XTyw6wpJIYuu7lKPFSjrGZs+Rlw7LwO
         YWwwqs+8Nvs/CqhmABRtjLglvGj8gKsx/q8v2F7K2A6mA4tqDAAodnuGFjLDElRMnFYc
         oOvtmBj3rMyOn3xPzq8Vl/Ww0WJwRmci7PCqULnGw2wtV6sHjgrjAJoo/LZ334HEnG2d
         fFqcX20MplSts/X+0UlE7OLyFwackggEwKZE1jRiYsICWCFUckiE6nYPDeTmxe6byLcA
         EruA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628476; x=1797233276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n0j2W39ZdpvRfrca9Xpicl2XhUV1sv8QgGqv/fi2w1E=;
        b=TUtbFDppSQLfB2p8qh+5wLPaeeyTEFOKP1HJ/tVrlJ76CfeAHLZd7k6b03rPMHV1aI
         Lw/Q8Bh8tEBKqCK7sqk3eE+riOpuVdYreFndMs7DwheBajK8DHS6Kc84P159/l4YOULc
         GPi6BH+au4XgVCHlf2gHmdtajgyYdUKR0B1gLtWyEvT66GxUtz6Gj3IGPL1cQb5WvbJP
         upn2EQpO2fUg81I/6B5QHxYO9Q/+hUsnw2A7jQqJyFM72Ml0hcalisdt/lKleK9MQww/
         KNowtFW/X1ZLsfE92w2oC+GXQrpUovIXWT9aVIR7BruzbotJT2qWyxE16l9cS1garF1o
         SOGA==
X-Gm-Message-State: APuU4Z8Q3g4oVyKeHnEoenkCVGVweWax/PkdspI2iWsXAPz/5XSvJHwC
	Bl4GqgtWa4tGTFHRN9YnBhyMkWBYhP33GaUneRgj+g7wog6F1sKNgV+l1NEQHYVpJQ==
X-Gm-Gg: AZFdTZcMQPw1NgSoKuS7GS8sS722kE7hBUQPNJPR3RC05PBlRqcmbTVuj/l+Uz65FUc
	TxsmxDmmN6wpvm+xDXEmWbwuvs4cK7nMNiWh6jXgwCksONi3jeJy6MGVbBZxA/4p/RACUtGujmf
	wcZcMzYmZDIeIKY5a1bDSgemLYNRw4wNj2WOWdZqigsNU6xJE/kyjQnAOyCO08EHHjwW1Vz7/Au
	xtCTX9TmtB1vk06m1TLnDhYRVsamwA2ul0suyOVFjmBSe2Dk0aY9tHOGEi1mjYcoW7SDoQ2dv5w
	D8D2am9gMcSfKl60YtS+XfQzaiocFSCmlydFHY5S0R7SJwj0JhlVveRE81Y/b9IBWV5zdZNaPVu
	gAwf9R5Dwb2h3ZlQNswTpBvtf2fq+aIui9TI8FaQGHp1I+Zl9z3v2le2MfjU6Kos9jnTck/XV6O
	59mCRHeaqcwVAby0MCGFY8xvrM13pmd39t//yJq+kBMeVt42dw094eKh5UszFS+6OucT6MS38gZ
	HU+GNPg7f84Mh/gBLM8bud/ROiLRV7g0O+4zSi9+m7DHytFlxdRg5gdr3HwrtZByFUw2YSUIydv
	y05l70WE9BicbJJ/jtgN50yn//LHPu9Z0U0K1wK9CrJxEiu/d2/ecNVNwWSAPHiAoQXdSMNHD+e
	Xp5xkffi/6pef0AlwulBwtNRceCjrRzQ+fb7rGO/GfuQbmL8vH95OEA4pn4T5/RB/8ucul3z4V6
	VwvI/gNsak4o2kDovQRtjlFMwpye8MvtqY6QaDFIYWaJkInrgnvgHN36SDgIoWCpAUwJtITMoM7
	A2uPVTcWsrONQ880kWqhCD6trzAArmn8LhRdnsZ4ABjoosO57fAVUZckb7Igv3T3qgtnAW1aC2O
	MlaVJYzQTsaztnkKw8owawRTQrp10prvJ/eFQ2dbTH0=
X-Received: by 2002:a17:907:858f:b0:c54:cfb7:892d with SMTP id a640c23a62f3a-c54cfb78bafmr324081266b.32.1796628475782;
        Sun, 06 Dec 2026 23:27:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.27.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:27:55 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Praneesh P <praneesh.p@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Mark Ruvald Pedersen <wabsie@gmail.com>,
	Rosen Penev <rosenp@gmail.com>
Subject: [PATCH ath-next v2 01/10] wifi: ath11k: use page_pool for the RX refill ring
Date: Mon,  7 Dec 2026 08:27:42 +0100
Message-ID: <20261207072751.1536114-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_232757_871432_220B19F0 
X-CRM114-Status: GOOD (  23.70  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RX refill ring takes every buffer from dev_alloc_skb(), maps it with
dma_map_single() and unmaps it again when the frame is reaped, so each
received frame costs one allocation from the per-CPU page-frag cache and
one map and unmap. Buffers of the ring also share that cache with
unrelated allocations, so one long-lived skb pins a whole high-order
page.

Give the refill ring of each radio its own page_pool. The pool keeps the
DMA mapping of its pages, the reap paths sync the buffer for the CPU
instead of unmapping it, and a freed skb returns its page to the pool.
Each order-1 page carries three 128-byte aligned buffers, about the
memory the page-frag allocation took for the same three. The pool holds
as many pages as the ring has entries. The monitor rings keep
dev_alloc_skb().

A defragmented frame that is reinjected into the refill ring is synced
for the device when it comes from the pool, and mapped as before
otherwise.

Mark Ruvald Pedersen's RFC proposed private page-frag caches for these
rings.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Link: https://lore.kernel.org/linux-wireless/20260719215817.2468580-1-wabsie@gmail.com/
Link: https://lore.kernel.org/linux-wireless/20261008-ath12k-pp-v1-0-68f888cd7eec@oss.qualcomm.com/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: rebased on the RX fixes v4, whose 10/14 adds ath11k_dp_rx_unmap_buf()
and maps a reinjected defragmented frame DMA_BIDIRECTIONAL; the page pool
branch now sits in that helper, and a reinjected frame not from the pool
keeps that direction.

 drivers/net/wireless/ath/ath11k/Kconfig |   1 +
 drivers/net/wireless/ath/ath11k/dp.h    |   4 +
 drivers/net/wireless/ath/ath11k/dp_rx.c | 163 ++++++++++++++++++------
 3 files changed, 131 insertions(+), 37 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/Kconfig b/drivers/net/wireless/ath/ath11k/Kconfig
index 99f625b82fe1d..5c949e8566492 100644
--- a/drivers/net/wireless/ath/ath11k/Kconfig
+++ b/drivers/net/wireless/ath/ath11k/Kconfig
@@ -3,6 +3,7 @@ config ATH11K
 	tristate "Qualcomm 802.11ax chipset support"
 	depends on MAC80211 && HAS_DMA
 	select QCOM_QMI_HELPERS
+	select PAGE_POOL
 	help
 	  This module adds support for Qualcomm Technologies 802.11ax family of
 	  chipsets.
diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 84f66839f0c6d..357185e45ae66 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -72,6 +72,7 @@ struct dp_srng {
 
 struct dp_rxdma_ring {
 	struct dp_srng refill_buf_ring;
+	struct page_pool *page_pool;
 	struct idr bufs_idr;
 	/* Protects bufs_idr */
 	spinlock_t idr_lock;
@@ -229,6 +230,9 @@ struct ath11k_pdev_dp {
 #define DP_RX_BUFFER_SIZE	2048
 #define	DP_RX_BUFFER_SIZE_LITE  1024
 #define DP_RX_BUFFER_ALIGN_SIZE	128
+#define DP_RX_PP_ORDER		1
+#define DP_RX_PP_FRAG_SIZE	ALIGN(SKB_HEAD_ALIGN(DP_RX_BUFFER_SIZE), \
+				      DP_RX_BUFFER_ALIGN_SIZE)
 
 #define DP_RXDMA_BUF_COOKIE_BUF_ID	GENMASK(17, 0)
 #define DP_RXDMA_BUF_COOKIE_PDEV_ID	GENMASK(20, 18)
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index cdc7754a65f95..2ee062188294f 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -8,6 +8,7 @@
 #include <linux/ieee80211.h>
 #include <linux/kernel.h>
 #include <linux/skbuff.h>
+#include <net/page_pool/helpers.h>
 #include "core.h"
 #include "debug.h"
 #include "debugfs_htt_stats.h"
@@ -340,6 +341,43 @@ static int ath11k_dp_purge_mon_ring(struct ath11k_base *ab)
 	return -ETIMEDOUT;
 }
 
+static bool ath11k_dp_rx_buf_is_pp(struct sk_buff *skb)
+{
+	return skb->pp_recycle && skb->head_frag;
+}
+
+static dma_addr_t ath11k_dp_rx_pp_dma_addr(struct sk_buff *skb)
+{
+	struct page *page = virt_to_head_page(skb->data);
+
+	return page_pool_get_dma_addr(page) +
+	       (skb->data - (u8 *)page_address(page));
+}
+
+static struct sk_buff *ath11k_dp_rx_pp_alloc_skb(struct dp_rxdma_ring *rx_ring)
+{
+	struct sk_buff *skb;
+	unsigned int offset;
+	struct page *page;
+	void *va;
+
+	page = page_pool_dev_alloc_frag(rx_ring->page_pool, &offset,
+					DP_RX_PP_FRAG_SIZE);
+	if (!page)
+		return NULL;
+
+	va = page_address(page) + offset;
+	skb = build_skb(va, DP_RX_PP_FRAG_SIZE);
+	if (!skb) {
+		page_pool_put_full_page(rx_ring->page_pool, page, false);
+		return NULL;
+	}
+
+	skb_mark_for_recycle(skb);
+
+	return skb;
+}
+
 /* Returns number of Rx buffers replenished */
 int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 			       struct dp_rxdma_ring *rx_ring,
@@ -371,23 +409,32 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	num_remain = req_entries;
 
 	while (num_remain > 0) {
-		skb = dev_alloc_skb(DP_RX_BUFFER_SIZE +
-				    DP_RX_BUFFER_ALIGN_SIZE);
-		if (!skb)
-			break;
+		if (rx_ring->page_pool) {
+			skb = ath11k_dp_rx_pp_alloc_skb(rx_ring);
+			if (!skb)
+				break;
 
-		if (!IS_ALIGNED((unsigned long)skb->data,
-				DP_RX_BUFFER_ALIGN_SIZE)) {
-			skb_pull(skb,
-				 PTR_ALIGN(skb->data, DP_RX_BUFFER_ALIGN_SIZE) -
-				 skb->data);
-		}
+			paddr = ath11k_dp_rx_pp_dma_addr(skb);
+		} else {
+			skb = dev_alloc_skb(DP_RX_BUFFER_SIZE +
+					    DP_RX_BUFFER_ALIGN_SIZE);
+			if (!skb)
+				break;
 
-		paddr = dma_map_single(ab->dev, skb->data,
-				       skb->len + skb_tailroom(skb),
-				       DMA_FROM_DEVICE);
-		if (dma_mapping_error(ab->dev, paddr))
-			goto fail_free_skb;
+			if (!IS_ALIGNED((unsigned long)skb->data,
+					DP_RX_BUFFER_ALIGN_SIZE)) {
+				skb_pull(skb,
+					 PTR_ALIGN(skb->data,
+						   DP_RX_BUFFER_ALIGN_SIZE) -
+					 skb->data);
+			}
+
+			paddr = dma_map_single(ab->dev, skb->data,
+					       skb->len + skb_tailroom(skb),
+					       DMA_FROM_DEVICE);
+			if (dma_mapping_error(ab->dev, paddr))
+				goto fail_free_skb;
+		}
 
 		spin_lock_bh(&rx_ring->idr_lock);
 		buf_id = idr_alloc(&rx_ring->bufs_idr, skb, 1,
@@ -421,8 +468,9 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	idr_remove(&rx_ring->bufs_idr, buf_id);
 	spin_unlock_bh(&rx_ring->idr_lock);
 fail_dma_unmap:
-	dma_unmap_single(ab->dev, paddr, skb->len + skb_tailroom(skb),
-			 DMA_FROM_DEVICE);
+	if (!rx_ring->page_pool)
+		dma_unmap_single(ab->dev, paddr, skb->len + skb_tailroom(skb),
+				 DMA_FROM_DEVICE);
 fail_free_skb:
 	dev_kfree_skb_any(skb);
 
@@ -433,16 +481,24 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	return req_entries - num_remain;
 }
 
-/* A defragmented MPDU is reinjected in the buffer of its first fragment,
- * which the host writes and the hardware reads, and is reaped like any
- * other RX buffer. Unmap it in the direction it was mapped.
+/*
+ * A page pool buffer stays mapped, the CPU only gets it back. Any other
+ * buffer is unmapped in the direction it was mapped: a defragmented MPDU is
+ * reinjected in the buffer of its first fragment, which the host writes and
+ * the hardware reads, and is reaped like any other RX buffer.
  */
 static void ath11k_dp_rx_unmap_buf(struct ath11k_base *ab, struct sk_buff *skb)
 {
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(skb);
+	unsigned int len = skb->len + skb_tailroom(skb);
 
-	dma_unmap_single(ab->dev, rxcb->paddr, skb->len + skb_tailroom(skb),
-			 rxcb->is_frag ? DMA_BIDIRECTIONAL : DMA_FROM_DEVICE);
+	if (ath11k_dp_rx_buf_is_pp(skb))
+		dma_sync_single_for_cpu(ab->dev, rxcb->paddr, len,
+					DMA_BIDIRECTIONAL);
+	else
+		dma_unmap_single(ab->dev, rxcb->paddr, len,
+				 rxcb->is_frag ? DMA_BIDIRECTIONAL :
+						 DMA_FROM_DEVICE);
 }
 
 static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
@@ -464,6 +520,11 @@ static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
 	idr_destroy(&rx_ring->bufs_idr);
 	spin_unlock_bh(&rx_ring->idr_lock);
 
+	if (rx_ring->page_pool) {
+		page_pool_destroy(rx_ring->page_pool);
+		rx_ring->page_pool = NULL;
+	}
+
 	return 0;
 }
 
@@ -497,6 +558,25 @@ static int ath11k_dp_rxdma_ring_buf_setup(struct ath11k *ar,
 	num_entries = rx_ring->refill_buf_ring.size /
 		ath11k_hal_srng_get_entrysize(ar->ab, ringtype);
 
+	if (ringtype == HAL_RXDMA_BUF) {
+		struct page_pool_params pp_params = {
+			.order = DP_RX_PP_ORDER,
+			.flags = PP_FLAG_DMA_MAP | PP_FLAG_DMA_SYNC_DEV,
+			.pool_size = num_entries,
+			.nid = NUMA_NO_NODE,
+			.dev = ar->ab->dev,
+			.dma_dir = DMA_BIDIRECTIONAL,
+			.max_len = PAGE_SIZE << DP_RX_PP_ORDER,
+		};
+		struct page_pool *pp;
+
+		pp = page_pool_create(&pp_params);
+		if (IS_ERR(pp))
+			return PTR_ERR(pp);
+
+		rx_ring->page_pool = pp;
+	}
+
 	rx_ring->bufs_max = num_entries;
 	ath11k_dp_rxbufs_replenish(ar->ab, dp->mac_id, rx_ring, num_entries,
 				   ar->ab->hw_params.hal_params->rx_buf_rbm);
@@ -508,9 +588,11 @@ static int ath11k_dp_rxdma_pdev_buf_setup(struct ath11k *ar)
 	struct ath11k_pdev_dp *dp = &ar->dp;
 	struct ath11k_base *ab = ar->ab;
 	struct dp_rxdma_ring *rx_ring = &dp->rx_refill_buf_ring;
-	int i;
+	int i, ret;
 
-	ath11k_dp_rxdma_ring_buf_setup(ar, rx_ring, HAL_RXDMA_BUF);
+	ret = ath11k_dp_rxdma_ring_buf_setup(ar, rx_ring, HAL_RXDMA_BUF);
+	if (ret)
+		return ret;
 
 	if (ar->ab->hw_params.rxdma1_enable) {
 		rx_ring = &dp->rxdma_mon_buf_ring;
@@ -3288,9 +3370,7 @@ static int ath11k_dp_rx_reap_mon_status_ring(struct ath11k_base *ab, int mac_id,
 				idr_remove(&rx_ring->bufs_idr, buf_id);
 				spin_unlock_bh(&rx_ring->idr_lock);
 
-				dma_unmap_single(ab->dev, rxcb->paddr,
-						 skb->len + skb_tailroom(skb),
-						 DMA_FROM_DEVICE);
+				ath11k_dp_rx_unmap_buf(ab, skb);
 
 				dev_kfree_skb_any(skb);
 				pmon->buf_state = DP_MON_STATUS_REPLINISH;
@@ -3306,9 +3386,7 @@ static int ath11k_dp_rx_reap_mon_status_ring(struct ath11k_base *ab, int mac_id,
 					pmon->buf_state = DP_MON_STATUS_MATCH;
 			}
 
-			dma_unmap_single(ab->dev, rxcb->paddr,
-					 skb->len + skb_tailroom(skb),
-					 DMA_FROM_DEVICE);
+			ath11k_dp_rx_unmap_buf(ab, skb);
 
 			__skb_queue_tail(skb_list, skb);
 		} else {
@@ -3598,11 +3676,20 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 	/* change msdu len in hal rx desc */
 	ath11k_dp_rxdesc_set_msdu_len(ab, rx_desc, defrag_skb->len - hal_rx_desc_sz);
 
-	paddr = dma_map_single(ab->dev, defrag_skb->data,
-			       defrag_skb->len + skb_tailroom(defrag_skb),
-			       DMA_BIDIRECTIONAL);
-	if (dma_mapping_error(ab->dev, paddr))
-		return -ENOMEM;
+	if (ath11k_dp_rx_buf_is_pp(defrag_skb)) {
+		paddr = ath11k_dp_rx_pp_dma_addr(defrag_skb);
+		dma_sync_single_for_device(ab->dev, paddr,
+					   defrag_skb->len +
+					   skb_tailroom(defrag_skb),
+					   DMA_BIDIRECTIONAL);
+	} else {
+		paddr = dma_map_single(ab->dev, defrag_skb->data,
+				       defrag_skb->len +
+				       skb_tailroom(defrag_skb),
+				       DMA_BIDIRECTIONAL);
+		if (dma_mapping_error(ab->dev, paddr))
+			return -ENOMEM;
+	}
 
 	spin_lock_bh(&rx_refill_ring->idr_lock);
 	buf_id = idr_alloc(&rx_refill_ring->bufs_idr, defrag_skb, 0,
@@ -3665,8 +3752,10 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 	idr_remove(&rx_refill_ring->bufs_idr, buf_id);
 	spin_unlock_bh(&rx_refill_ring->idr_lock);
 err_unmap_dma:
-	dma_unmap_single(ab->dev, paddr, defrag_skb->len + skb_tailroom(defrag_skb),
-			 DMA_BIDIRECTIONAL);
+	if (!ath11k_dp_rx_buf_is_pp(defrag_skb))
+		dma_unmap_single(ab->dev, paddr,
+				 defrag_skb->len + skb_tailroom(defrag_skb),
+				 DMA_BIDIRECTIONAL);
 	return ret;
 }
 
-- 
2.53.0


