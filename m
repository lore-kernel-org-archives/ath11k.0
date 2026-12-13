Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4147F606A31D
	for <ath11k@archiver.kernel.org>; Sun, 13 Dec 2026 14:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WuxFhMqQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WY+E0nw9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bDgRKkrAArHTdskgLK1wPF8rvo7W9DW4BN2rf81C+04=; b=WuxFhMqQ0gP2Y60+FN6TT5sXoN
	CyaZ0hQMrwdGzqTYB/LK5C4Gq5wGqy8NGuGW71KiRBz9LnEbICqvz09ttxl98Bq729RzQecvav3fF
	dPqlJp+wt4RP36kpJ1WhD8UMR5gLy1uV6tufthqYEb+Wrcs7Jlirkph50S6ihAIoPnETrfB3+MRdL
	xAfDHxP5ROEy7e/gPce4SncXzsRKMLEL9fifr9J7YSN55iiTy+xIW12wBNAwHlijctDAICMT4dAqf
	npuTyd/IPYfmlPzyAUjt0TxU1RIYn2doVxdcEQ+VzA7nppE7XqNaVZ5+zz7KQON6ef/tvFD1jQnhB
	+C9+FyJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckLO-0000000555I-3jia;
	Sun, 13 Dec 2026 14:14:30 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckLM-0000000554V-0Qq6
	for ath11k@lists.infradead.org;
	Sun, 13 Dec 2026 14:14:29 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso121360a12.2
        for <ath11k@lists.infradead.org>; Sun, 13 Dec 2026 06:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797171267; x=1797776067; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bDgRKkrAArHTdskgLK1wPF8rvo7W9DW4BN2rf81C+04=;
        b=WY+E0nw90NRY3gNJhFVUt/zrkX8BsyRGqleLmfpr1XQdicDmkIrZE7BD2wDaIvPVh7
         q3z/Udv3oMgexfURcubRiG6PfeJe9Xsi+OF/67aCEcWmbDZVDCpASrSFfmWKT+le8Fo2
         Y1DV+Ymbk0KZ7fx5QVGA6TiL4e27Y8t22ok1uCvVIaPy8691X24ycdb1YwJgaOPkLWo3
         EpUdkJZ3ZvYKdBQYkXxz7La5IKMp3zQpeSDwxmnf61iOxxbLGdrswUCmEPkjgXryQcO9
         XLF/0FCmo8voWnsAez8+M4BcANIqoG0iYyOO8E6EdvOvcq6xUTGhQPIrtTz5odY0uRuq
         J4Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797171267; x=1797776067;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bDgRKkrAArHTdskgLK1wPF8rvo7W9DW4BN2rf81C+04=;
        b=EFFJBhAxhK36u0EGTZdldl5QbQLqkfmfS5sHv7JqWAcO34eEpROyM/5UTgJQUEBT3V
         ClUbQ4tSLJ8iULXln5zNfTuS7FbAjma1MpWe3sFxDoaAFvogAMGIx3LZqfk6NYpavY66
         /LMdl3sX3GSN9m0gTrnLFZOT9oNbliLInce2Sf5kTu+QUYeTaOsAysW5hXKM9CrDLDVG
         qmEm+uchA/fFXtdD/RB/kL/RM+HA5oBCassmtfryZDFwfBg+4D/SqKVk8Qn2MqO1epNX
         18+JRjCxb9JRorWy13BKIPe1bjRFTBQXIQrZiRJT810KcZC3K0GE3/7YplKrgsDPLdQL
         Q14g==
X-Forwarded-Encrypted: i=1; AL+hErHpFwDvvQPa4qqUyoEJ0WWC9atqAhVueyVYET5Q1AJQuPYuzpoI6ta1qEqgmGJTUQrSGY3OiS0=@lists.infradead.org
X-Gm-Message-State: APuU4Z+k8c7P9oqUGbyhYFcTVqJr72z0WxOEwD0Ch+i6l5wKS+TFYUE5
	uxV4psto1Ldd84tC2FbfMNaIdH2kBhK0nyjr36RGii/p44O+45Vl0blV
X-Gm-Gg: AZFdTZdL5KHW7j9GWG8e8dg7FQwjRybG9eoa96AHefpfn+gcmSnIh+JJAiJqwKgjiF9
	KPviPjYhH6lqv4EyN5qtbLqPTMyU5Marit+IxBezH2+O92Q5QjTXI7Fn6zpRrTm/LgrsQKUseUW
	c8o6mFCicYPzyPOB7UplNsbQV5lCvbvn1EsgoKCNbFHylKIapdmFmoZtEKmwRzF5MStUDGQ1ajh
	EHCp5ijOXUz02UjJtV4AQtxovyVMEUmKSoQ044PM4mm4tGuVRKK3T3tIfi4RxiaDvyQ6XtfBoHS
	u2RiSpp5eR+paE4eOH8LfWXE0Sp4vmlxjl0f5mTTIy0JaPMRrqyisrFBw1vdGzVKlzxaAQrd4Ri
	9qToCs+uqHmk+LC3Urd1ifljjN94GnrzJf84PmiRONK9wh9krPz+SPQjRsG6qYY+Uifjx2sEvuI
	ZslvB2DZZtEEys4dX4zvtmwlyXKVYVhs43s4TadQR8FlNsUabA1Iy1OgH5HqrpzSVXA3TMlKgCj
	fOMKLnIOa86wPqJzADyTFKAMQjdIi/VxbFnezof/rWGyGHoufka0RoeeYl9nCyYlYhiuC6pUPdK
	cIn0k9DFNci9tGfhVgguHZf6g2u53mV6HnlpaA0Pumm4qszAl/0fm3wuwUlYxK6h9oLPe7XBMDr
	xOFXkUvavZ3sTHNKidAWleo0E3/M=
X-Received: by 2002:a05:6a20:c904:b0:3f9:b55e:10bb with SMTP id adf61e73a8af0-422f4d8e322mr3067005637.87.1797171267336;
        Sun, 13 Dec 2026 06:14:27 -0800 (PST)
Received: from CHARIZARD.lan ([152.59.79.53])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1ca733ed8sm158314a12.15.2026.12.13.06.14.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:14:27 -0800 (PST)
From: Sahil Bakshi <sahilbakshi2001@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Mark Ruvald Pedersen <wabsie@gmail.com>,
	Sahil Bakshi <sahilbakshi2001@gmail.com>
Subject: [PATCH] wifi: ath11k: use private page frag caches for RXDMA rings
Date: Sun, 13 Dec 2026 14:14:10 +0000
Message-ID: <20261213141410.5376-1-sahilbakshi2001@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_061428_272348_1AD13E6A 
X-CRM114-Status: GOOD (  15.97  )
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

From: Mark Ruvald Pedersen <wabsie@gmail.com>

ath11k allocates RXDMA skb heads with dev_alloc_skb(), which draws from a
shared per-CPU page_frag cache.  Two ownership captures found bounded ring
and IDR occupancy while page-frag backing grew, and found current or
historical cross-origin fragments on 86-87% of the final tracker-visible
physical pages.  This lifetime mixing can retain sparsely occupied
high-order pages even though logical buffer ownership remains bounded.

Give each RXDMA ring its own page_frag cache and allocate both regular RX
and monitor-status skb heads from it.  New fragments allocated through
distinct dp_rxdma_ring instances can no longer share backing pages
with one another or with CE allocations.  A monitor-destination path
that intentionally reuses the data ring also reuses that ring's cache.
This does not address lifetime stranding within one ring, so the live
memory benefit must be measured separately.

The existing alignment code calls skb_pull() on an empty skb, so a
positive alignment delta is rejected and the data pointer does not move.
Use skb_reserve() while the skb is still empty; the existing extra 128
allocation bytes retain at least DP_RX_BUFFER_SIZE bytes of DMA tailroom.

The refill paths already serialize each cache with the corresponding
SRNG lock.  HIF IRQ and NAPI processing are already quiesced in
ath11k_core_reconfigure_on_crash() before teardown (see commit
e56c9d429ba0 ("wifi: ath11k: fix unbalanced IRQ enable/disable during
suspend/resume")).  Drain the cache only after all ring-owned skbs have
been unmapped and freed and the IDR is destroyed.

Tested-on: IPQ8074 hw2.0 WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1
Signed-off-by: Mark Ruvald Pedersen <wabsie@gmail.com>
Signed-off-by: Sahil Bakshi <sahilbakshi2001@gmail.com>
---
Forwarding Mark Ruvald Pedersen's patch from OpenWrt PR #24254, rebased
onto ath/for-next (the core.c ath11k_hif_irq_disable() hunk was dropped
since commit e56c9d429ba0 is already in tree, and <linux/gfp.h> is
ordered alphabetically after <linux/fips.h>).

Tested on OpenWrt (backports-7.2, Linux 6.18.67) on a 512 MiB dual-radio
JioRouter AX6000 JIDU6411 (IPQ9574 AHB 2.4 GHz + QCN9074 hw1.0 PCIe
5 GHz, FW memory mode 2): MemAvailable improved from 86,548 kB to
154,348 kB (+67,800 kB) with 30 free order-10 buddyinfo blocks and 0
RXDMA overflows / TX failures in soc_dp_stats.
 drivers/net/wireless/ath/ath11k/dp.h    |  2 +
 drivers/net/wireless/ath/ath11k/dp_rx.c | 51 ++++++++++++++++++++-----
 2 files changed, 44 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 84f66839f..4e27c49f4 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -7,6 +7,7 @@
 #ifndef ATH11K_DP_H
 #define ATH11K_DP_H
 
+#include <linux/mm_types.h>
 #include "hal_rx.h"
 
 #define MAX_RXDMA_PER_PDEV     2
@@ -72,6 +73,7 @@ struct dp_srng {
 
 struct dp_rxdma_ring {
 	struct dp_srng refill_buf_ring;
+	struct page_frag_cache frag_cache;
 	struct idr bufs_idr;
 	/* Protects bufs_idr */
 	spinlock_t idr_lock;
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b34..e0c1e511b 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -5,9 +5,11 @@
  */
 
 #include <linux/fips.h>
+#include <linux/gfp.h>
 #include <linux/ieee80211.h>
 #include <linux/kernel.h>
 #include <linux/skbuff.h>
+#include <net/sock.h>
 #include "core.h"
 #include "debug.h"
 #include "debugfs_htt_stats.h"
@@ -340,6 +342,35 @@ static int ath11k_dp_purge_mon_ring(struct ath11k_base *ab)
 	return -ETIMEDOUT;
 }
 
+static struct sk_buff *
+ath11k_dp_rx_alloc_skb(struct dp_rxdma_ring *rx_ring, unsigned int len)
+{
+	struct page_frag_cache *cache = &rx_ring->frag_cache;
+	gfp_t gfp_mask = GFP_ATOMIC | __GFP_NOWARN;
+	struct sk_buff *skb;
+	void *data;
+
+	len += NET_SKB_PAD;
+	len = SKB_HEAD_ALIGN(len);
+
+	if (sk_memalloc_socks())
+		gfp_mask |= __GFP_MEMALLOC;
+
+	/* Refill paths serialize the per-ring cache with the SRNG lock. */
+	data = page_frag_alloc(cache, len, gfp_mask);
+	if (!data)
+		return NULL;
+	skb = build_skb(data, len);
+	if (!skb) {
+		page_frag_free(data);
+		return NULL;
+	}
+
+	skb_reserve(skb, NET_SKB_PAD);
+
+	return skb;
+}
+
 /* Returns number of Rx buffers replenished */
 int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 			       struct dp_rxdma_ring *rx_ring,
@@ -371,16 +402,16 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	num_remain = req_entries;
 
 	while (num_remain > 0) {
-		skb = dev_alloc_skb(DP_RX_BUFFER_SIZE +
-				    DP_RX_BUFFER_ALIGN_SIZE);
+		skb = ath11k_dp_rx_alloc_skb(rx_ring, DP_RX_BUFFER_SIZE +
+					     DP_RX_BUFFER_ALIGN_SIZE);
 		if (!skb)
 			break;
 
 		if (!IS_ALIGNED((unsigned long)skb->data,
 				DP_RX_BUFFER_ALIGN_SIZE)) {
-			skb_pull(skb,
-				 PTR_ALIGN(skb->data, DP_RX_BUFFER_ALIGN_SIZE) -
-				 skb->data);
+			skb_reserve(skb,
+				    PTR_ALIGN(skb->data, DP_RX_BUFFER_ALIGN_SIZE) -
+				    skb->data);
 		}
 
 		paddr = dma_map_single(ab->dev, skb->data,
@@ -453,6 +484,8 @@ static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
 	idr_destroy(&rx_ring->bufs_idr);
 	spin_unlock_bh(&rx_ring->idr_lock);
 
+	page_frag_cache_drain(&rx_ring->frag_cache);
+
 	return 0;
 }
 
@@ -2872,16 +2905,16 @@ static struct sk_buff *ath11k_dp_rx_alloc_mon_status_buf(struct ath11k_base *ab,
 	struct sk_buff *skb;
 	dma_addr_t paddr;
 
-	skb = dev_alloc_skb(DP_RX_BUFFER_SIZE +
-			    DP_RX_BUFFER_ALIGN_SIZE);
+	skb = ath11k_dp_rx_alloc_skb(rx_ring, DP_RX_BUFFER_SIZE +
+				     DP_RX_BUFFER_ALIGN_SIZE);
 
 	if (!skb)
 		goto fail_alloc_skb;
 
 	if (!IS_ALIGNED((unsigned long)skb->data,
 			DP_RX_BUFFER_ALIGN_SIZE)) {
-		skb_pull(skb, PTR_ALIGN(skb->data, DP_RX_BUFFER_ALIGN_SIZE) -
-			 skb->data);
+		skb_reserve(skb, PTR_ALIGN(skb->data, DP_RX_BUFFER_ALIGN_SIZE) -
+			    skb->data);
 	}
 
 	paddr = dma_map_single(ab->dev, skb->data,

base-commit: 3b39391ba07d70fe9ad7143d6fd42ccc40e95325
-- 
2.53.0


