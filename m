Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0141B606A335
	for <ath11k@archiver.kernel.org>; Mon,  7 Dec 2026 07:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sE9MLebu;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OL+bhg/9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=99dTw/L15lNDwH/moPlPXyUZjEQrctPkNhf38Mmf91s=; b=sE9MLebu6NEVEg
	z8qiTaDVUgLMwyY77FIiMo1R0kBQ7/o+fYegRCM6iJJ8SRuoKZ5yvtx+j9gQcxNK8Qk27kaGFHmdA
	JnJqZpxYyR+4JUkRJQ32rzkbpIKWk+3/9ZwkCxWZwNWxNocMYqvN9moWmPRhAxRqBeGc/YPAbJCVz
	Da9DLeD7DAzLsY4lMScvjwxh/FEl141aQ6U1obk8BVLVgMld3xQlqWiZOIrZ8NxNjoaWIm8Og+k29
	Dh9qQAIVu4VxZwcqbiXquvycXzCb/vMH8b8oOaiO5iCEHFXQ2qzlTs8vha89thRzRnovc8T3MUX6S
	PeYvivsTvztYDb0NB7OA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT8z-00000004mmM-2r1U;
	Mon, 07 Dec 2026 07:28:17 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT8t-00000004maf-2HBF
	for ath11k@lists.infradead.org;
	Mon, 07 Dec 2026 07:28:16 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c50aaad19fbso357446866b.0
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 23:28:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628490; x=1797233290; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99dTw/L15lNDwH/moPlPXyUZjEQrctPkNhf38Mmf91s=;
        b=OL+bhg/9eYUc/A9cNGpdhPOTVP6bJ4c6pF0AWH7VJ6LqzHiRepPo9Mbt7LnhQrsWMy
         ME3BzZDPz03HBrjHoMydl3wqYywU/2YIXyKLoj0A7O8AVL7mR9C691VVKnZv8CHynJtB
         /5xuT/YCt6u72cZNW6sQIQ3jKiBdManHGfqizpVyxW7/FKKi8BZpVLFr5uQd39I+bk/Q
         rw4Lz+MMlHTX+ita726nB90llpLqtUjn3Yx+BXMiUYXtPhIQt8Ud1mmQqKFDiGoVxoep
         +19AFdYBJ3AhpqgUN5IYlMH1pWloGNLZ7PP62s5W5Sn/BusXpYhHhM1U/Oa4sXaAuehK
         j3Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628490; x=1797233290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=99dTw/L15lNDwH/moPlPXyUZjEQrctPkNhf38Mmf91s=;
        b=ny1ZQFMCsiqbNYUmu7golVKrg1fBHyxVhq7HWAHemEMAjk6KFOTGyTg2gokn5w31AY
         FPhKT9rZ/s9r/QNqtrkEKh0TKd72HDytwLjUYGE6m0g597k34jmRwZPJ0irUxDupICV4
         YPIPY/P2kYkFCKnxYghX8dP8+YK8s17bS9j69/cibzgz57zJRpwMmPmZagp+d5lm9zCj
         WTyq0DQ0HgYiyMnZka7uC7M2GxXy4FnG+8+lFtW9mesdmw/ltQJRIktt0se5LKfDjyQM
         VY4BvJyiAFJI8RiqkoYBjsBWk3xBZnyeayIaQoSVjONIUXcaH/ylxtPNcP/wANSAidHW
         7Z2Q==
X-Gm-Message-State: AB4q+uGbbBh9sc3hcw8JIUWXuV+hyQqnodCMbkAkjTMyWLbQBjonPAf5
	kpBtnBNFKXXjL+cKOfJBY/KqvuLXqDfzFuiDkqTBpdE2ueOvzO78s37YETqPPNK8Ag==
X-Gm-Gg: AZFdTZc0jy0KvAVryRXTpibMJVboGkzn10pdwEBcfNWsoFdVz+CADOQLwGFuyoHUqw9
	hneLnYfJe0PjszGm0DnCC8BwMfF+bcMKVBai0bLx+i1qezYF8K+c/wRElHCQyGSxfBg3MYiGlaU
	veIpEVYkcfjroyCnM3Lz8NFuyxAll3mfluL1vuDC17A0bbfUTSholzNDlCMjnuFMOsaMpi7hqcn
	ov7NJ+jhJ3TR+F4r9i3kvwZ6ulC/TysrT2TaX4uYpH++n+JYN16fnDqNmWeJli2y5ZMNgr8GEtM
	TofUF+OI9/Jc7CjSFtyQUaK+mpmTLV/jIEqS7jxRFlGP0BCipRdEEQ9LqFu4Urrg7kyfE1obN3Z
	NDlxkhe8zVH1Xb+rPANIvqXP9pElA4F8NwPtmzbuX7Os3o/d+TZ+PnWbyyTyFd1qIgMw6mFtkTw
	F0EjcWzUAwCZ4rxQG7Ak+eIDpCb6UmQ+eP0rGVtztTGXXFkesweet41r4GLrzAWn+jf2TFJ6TCR
	jC+Bh3+f71cP7Y1qWaj9tgU7RyQo33gcQFJ3xdbOyp+Aif7U9SDL4mavv8HTubqQsbymXDdHR9d
	sI12SNWMAvmpfun2Z8oQp78UWwOOVugqG0UbzpP5YZOg00Ln73oDOBCi5el7hYPpsBustEU1RUv
	pW1R5wZcl4I68e+OL+CQcZ6RCgLFRKN9qyy7MEfw/qAPTDZdEQkRktTpGVJIfj4BEq+2pqg9lxo
	DDvGksFiuPMMqugsNkNoIzGKDPaUJ5FK5YCL4l4iIi1rYSLz7h2xD5BxQcbCG6thRR0/n9hld3q
	8pFJTeQy467yRvjzKpSZYOCyB6pn41/GwTyLCyLBYZT+Z3Gr45xS7ojS3dQ53qYBAEh1FHrPkqi
	o8driLgWuElXQO+MuEFLiYSPJvblYCSx/pBhBK8Iy8AQYz1aOuT1yjRIaTx+3a6N
X-Received: by 2002:a17:907:841:b0:c4c:f85f:aa2b with SMTP id a640c23a62f3a-c52624b80bfmr546467666b.24.1796628489827;
        Sun, 06 Dec 2026 23:28:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.28.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:09 -0800 (PST)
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
Subject: [PATCH ath-next v2 09/10] wifi: ath11k: hand the CPU only the part of a REO buffer the device wrote
Date: Mon,  7 Dec 2026 08:27:50 +0100
Message-ID: <20261207072751.1536114-10-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_232811_642511_8C7A49FB 
X-CRM114-Status: GOOD (  28.84  )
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

The REO reap takes each page pool buffer back from the device with a
dma_sync_single_for_cpu() over the whole buffer, 2048 bytes, while the
device wrote the descriptor, the L3 padding and the MSDU, whose length
the REO entry carries. A TCP acknowledgment, which is what a station
sends back on downlink, takes 453 bytes of it on IPQ8074 (384 of
descriptor, at most 3 of padding, 66 of frame): on a non-coherent system
the invalidation walks 32 cache lines where 8 hold what the device wrote.

Take back the descriptor, the largest padding of the two padding fields
and the MSDU length of the entry. The buffers of an MSDU that spans
several, the one with the continuation bit and the ones after it on the
ring, are taken whole as before; whether the last entry reaped had the
bit is kept per ring, so a chain split between two polls is still seen.
The length taken is recorded in the frame's control block, and
ath11k_dp_rx_process_msdu() takes back the rest, up to the length the
descriptor gives, before it reads the frame, should that be longer than
the entry's: the CPU never reads a byte of the buffer it has not
invalidated after the device wrote it. A line past what was taken back
is not read and may hold a stale copy; the page pool syncs the whole
page for the device before the device gets it again, and the reap of its
next frame invalidates what that frame covers.

A buffer of its own, without a page pool, is unmapped whole as before.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: rebased on the ath11k_dp_rx_unmap_buf() of the RX fixes v4 10/14, so
a buffer not from the pool is unmapped in the direction it was mapped.

 drivers/net/wireless/ath/ath11k/core.h  |  2 +
 drivers/net/wireless/ath/ath11k/dp.h    |  4 ++
 drivers/net/wireless/ath/ath11k/dp_rx.c | 72 ++++++++++++++++++++++---
 3 files changed, 70 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 4eb40e674c14d..6b05b2e4d9268 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -142,6 +142,8 @@ struct ath11k_skb_rxcb {
 	u8 tid;
 	u16 peer_id;
 	u16 seq_no;
+	/* the bytes of the buffer from its start that the CPU took back */
+	u16 sync_len;
 	struct ieee80211_sta *sta;
 };
 
diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 5e973c337cb2f..861cf65c5218a 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -234,6 +234,8 @@ struct ath11k_pdev_dp {
 #define DP_RX_BUFFER_SIZE	2048
 #define	DP_RX_BUFFER_SIZE_LITE  1024
 #define DP_RX_BUFFER_ALIGN_SIZE	128
+/* The most L3 header padding the msdu_end TLV of any chip gives */
+#define DP_RX_L3_PAD_MAX	3
 #define DP_RX_PP_ORDER		1
 #define DP_RX_PP_FRAG_SIZE	ALIGN(SKB_HEAD_ALIGN(DP_RX_BUFFER_SIZE), \
 				      DP_RX_BUFFER_ALIGN_SIZE)
@@ -279,6 +281,8 @@ struct ath11k_dp {
 	struct dp_srng reo_cmd_ring;
 	struct dp_srng reo_status_ring;
 	struct dp_srng reo_dst_ring[DP_REO_DST_RING_MAX];
+	/* the last entry reaped from the ring had the continuation bit */
+	bool reo_dst_cont[DP_REO_DST_RING_MAX];
 	struct dp_tx_ring tx_ring[DP_TCL_NUM_RING_MAX];
 	struct hal_wbm_idle_scatter_list scatter_list[DP_IDLE_SCATTER_BUFS_MAX];
 	struct list_head reo_cmd_list;
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index cc34161007e46..b00c902819227 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -546,23 +546,60 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 }
 
 /*
- * A page pool buffer stays mapped, the CPU only gets it back. Any other
- * buffer is unmapped in the direction it was mapped: a defragmented MPDU is
- * reinjected in the buffer of its first fragment, which the host writes and
- * the hardware reads, and is reaped like any other RX buffer.
+ * Hands a receive buffer back to the CPU. Of a page pool buffer, which stays
+ * mapped, the first @want bytes, or all of it for a @want of 0 or past its
+ * end, and records how much in sync_len. Any other buffer is unmapped whole,
+ * in the direction it was mapped: a defragmented MPDU is reinjected in the
+ * buffer of its first fragment, which the host writes and the hardware
+ * reads, and is reaped like any other RX buffer.
  */
-static void ath11k_dp_rx_unmap_buf(struct ath11k_base *ab, struct sk_buff *skb)
+static void ath11k_dp_rx_unmap_buf_len(struct ath11k_base *ab,
+				       struct sk_buff *skb, unsigned int want)
 {
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(skb);
 	unsigned int len = skb->len + skb_tailroom(skb);
 
-	if (ath11k_dp_rx_buf_is_pp(skb))
+	BUILD_BUG_ON(FIELD_MAX(RX_MSDU_END_INFO2_L3_HDR_PADDING) >
+		     DP_RX_L3_PAD_MAX);
+	BUILD_BUG_ON(FIELD_MAX(RX_MSDU_END_INFO4_L3_HDR_PADDING) >
+		     DP_RX_L3_PAD_MAX);
+
+	if (ath11k_dp_rx_buf_is_pp(skb)) {
+		if (want && want < len)
+			len = want;
 		dma_sync_single_for_cpu(ab->dev, rxcb->paddr, len,
 					DMA_BIDIRECTIONAL);
-	else
+	} else {
 		dma_unmap_single(ab->dev, rxcb->paddr, len,
 				 rxcb->is_frag ? DMA_BIDIRECTIONAL :
 						 DMA_FROM_DEVICE);
+	}
+	rxcb->sync_len = len;
+}
+
+static void ath11k_dp_rx_unmap_buf(struct ath11k_base *ab, struct sk_buff *skb)
+{
+	ath11k_dp_rx_unmap_buf_len(ab, skb, 0);
+}
+
+/*
+ * Takes back from the device the bytes of @msdu past those it took at the
+ * reap, up to @need, for a frame whose descriptor says it is longer than
+ * its REO entry did.
+ */
+static void ath11k_dp_rx_sync_more(struct ath11k_base *ab, struct sk_buff *msdu,
+				   unsigned int need)
+{
+	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
+	unsigned int len = msdu->len + skb_tailroom(msdu);
+
+	need = min(need, len);
+	if (likely(need <= rxcb->sync_len))
+		return;
+
+	dma_sync_single_for_cpu(ab->dev, rxcb->paddr + rxcb->sync_len,
+				need - rxcb->sync_len, DMA_BIDIRECTIONAL);
+	rxcb->sync_len = need;
 }
 
 static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
@@ -2953,6 +2990,8 @@ static int ath11k_dp_rx_process_msdu(struct ath11k *ar,
 					sizeof(struct hal_rx_desc));
 			goto free_out;
 		}
+		ath11k_dp_rx_sync_more(ab, msdu, hal_rx_desc_sz + l3_pad_bytes +
+				       msdu_len);
 		skb_put(msdu, hal_rx_desc_sz + l3_pad_bytes + msdu_len);
 		skb_pull(msdu, hal_rx_desc_sz + l3_pad_bytes);
 	} else {
@@ -3110,6 +3149,8 @@ static void ath11k_dp_rx_prefetch_frame(struct ath11k_base *ab,
 int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 			 struct napi_struct *napi, int budget)
 {
+	unsigned int want;
+	u32 info0;
 	struct ath11k_dp *dp = &ab->dp;
 	struct dp_rxdma_ring *rx_ring;
 	int num_buffs_reaped[MAX_RADIOS] = {};
@@ -3150,6 +3191,21 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 				   cookie);
 		mac_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_PDEV_ID, cookie);
 
+		/*
+		 * The device wrote the descriptor, the padding and the MSDU
+		 * of the length the entry gives. A buffer of an MSDU that
+		 * spans several, which follows one with the continuation bit
+		 * or has it, is taken whole.
+		 */
+		info0 = desc->rx_msdu_info.info0;
+		want = ab->hw_params.hal_desc_sz + DP_RX_L3_PAD_MAX +
+		       FIELD_GET(RX_MSDU_DESC_INFO0_MSDU_LENGTH, info0);
+		if (dp->reo_dst_cont[ring_id] ||
+		    (info0 & RX_MSDU_DESC_INFO0_MSDU_CONTINUATION))
+			want = 0;
+		dp->reo_dst_cont[ring_id] =
+			!!(info0 & RX_MSDU_DESC_INFO0_MSDU_CONTINUATION);
+
 		if (unlikely(buf_id == 0))
 			continue;
 
@@ -3175,7 +3231,7 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 		spin_unlock(&rx_ring->bufs_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
-		ath11k_dp_rx_unmap_buf(ab, msdu);
+		ath11k_dp_rx_unmap_buf_len(ab, msdu, want);
 		if (cached)
 			ath11k_dp_rx_prefetch_frame(ab, msdu);
 
-- 
2.53.0


