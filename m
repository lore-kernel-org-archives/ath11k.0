Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0708E606A6A5
	for <ath11k@archiver.kernel.org>; Mon,  7 Dec 2026 07:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IkxsjJST;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=i4KVexkW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=32Kq38h8NQiKRNcU2Oobug3JNhDlYIxWatAplXPU1Iw=; b=IkxsjJSTvxhFXO
	7z/Hy6AYKNA65++EUOC6ChOe4DzAqR3LjUUSpb4h1qPwPbyBe/FwZpWE/oik20Bes8Mh9SqoyRfMM
	NPILKsRVzpwkXuvLBNVPqVYLQNYMHtyZWDYGNwZoseeAA/4657u2H9GAt5VgP7Ei3EIytxvodYf1Z
	fZO4lkfSlWlK/Q+I/uzknKnRiXJoupTUj4kZ86g5jeDKNBXNFbqWEMTRKEMx7aMlhxFXtAnTnTjnC
	/4Gq3DA30Qb68UHmUPJ7RP6uT39USRkOPh6zLZm5iLwxKbW2czBpOGRNosD9MfiSvHAxwkfHS3MGL
	P99NyZ5hopdFRKQAW2Dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT8k-00000004mS9-2K6z;
	Mon, 07 Dec 2026 07:28:02 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT8h-00000004mOg-3dPM
	for ath11k@lists.infradead.org;
	Mon, 07 Dec 2026 07:28:01 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c5545be03dcso157396466b.2
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 23:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628478; x=1797233278; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=32Kq38h8NQiKRNcU2Oobug3JNhDlYIxWatAplXPU1Iw=;
        b=i4KVexkWTZMaEfMGGBWg2YgKbvjgvzN9FSzDSwDIENLW6+3BrSJL0kytQ28W8MDDE0
         Tovt5txxoTK4iVI80rr65JS583hydsPdPWEESIeES0T8RzE7dn3WWHJ361uXOa4s8dnK
         VYSMRSQIVeotq+hCBOstYXzx2XJy7h45d0b/SBj7R1M0RltaQZf0XNjtQYrmKk1jM67z
         iZNXSf2PkC96ojKTCAsKuF7n9c2/kMrD01E2gNpSLt4OgllH/dM9O484OLwNOWdTgwOX
         VLEVOIGnZ+vztci9nJNlXTJZbnkWOUbA+bMBjOLA/IAOzD+K7n/B9D/dlabYdmdK0LWg
         Sf/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628478; x=1797233278;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=32Kq38h8NQiKRNcU2Oobug3JNhDlYIxWatAplXPU1Iw=;
        b=0JsSHBJFMygazxUvimuimJ+z7i59VV1O6QPFEdp3l1CWJqdUuEKFeZAIAEmik4vufH
         r7DULf7g29MqbFE4BuyQv9L2b7VV5+HUcHzECt7vvFVJ+yCjZWasZvXzpJCLVm6OF+qL
         o75Plrp+3X1kf+r95iFYCui3djP6TONMeW5F9KKpxODku/8GHmoHXBubTXovF2QXU2qH
         U8EL6aGeuc53KD+CC+LqAxtY47N+nLTTGwLs92X75nUTldzKupS8HdXX48cQmZn3bYoR
         nLspMiy1+Kf4ug2y3igHszERfp2oz8q3GN0eZd6lYoBkCY46vn+ag8hfZLQtrF4Yfs0y
         o7sg==
X-Gm-Message-State: APuU4Z8Tti3ukfR/W0R9f64qOqj+7DLUaKAwNy2tRWhxffxJZNWKEP/k
	MR6pwGvx0IENNDyVpIIvf9gIzPK6gk496AJzMCSvBIM4L1KOLhnpCZ4xrdvRilyxmg==
X-Gm-Gg: AZFdTZchVk9swRn5A5EYR7bIpW7WV8EYVd+wkGDY601FI5O39EEXp63rJ9LP8lLAs/5
	NPsuq23dkw3Pm3bd1JQ8maDN37ZedHSp8Jv1IZk7swx5okDlfzSoOS5MrMuJiPuNR62dgWl02ga
	Msh008BhBd+0eNMqQTQN92aM2y9JlS79xau9xSNo1d60LtS+1Byib8w+QG6XZZbkPfMz3y9Ivff
	hdo00+Qvt2QF01cLF/6Px3IaQyS6qtPC+Qnmzqj4vPRA77yyvhuQF3Clo2D2U5jD7q6yiaGK3Gr
	wTo1Km8dGshbY0sbQ0FQSWfjm2SSfM7Z8iRPERL/P/NJsjwU2P5+ETuHXuloOZeFeHDsjoRwYHI
	1uw5tHoFsvTqD/HzZvaew6H141vVNmYQ3vIm9ZF9c4soaqyuB4p8zuo1zat5XzrFn4QCCfAQkkP
	+GGR7CMhxx+zbfxmYIe1Fsz3AS9mIViZrVhR77oDFxlG0y0tTzC8JTDKS48rQ8UEY75qNy3KqLX
	7LNWMj1rVNAw4Sx+EW3AFF6bR+UaJT3wJikmAgQyk1FavdFuubDHeb2zMyXOfIL2a13xFuqi4Ve
	sYZH3A0iBtr2ZFOCnRTpYD2IiWS8wbRcFzG4fWdf6urY3XY+vmr5iwozTj5YYMfwudusCiZxwe6
	3VrBS4gInkgDzaxMmtxJHwMyjDR7425B0hPQoe42q09KFcvYahL5v8ax0APFUfhCs7H6wbzGej4
	M0Ot6UfkxBW7JH5nyCoF56QODVexLU50q7baIW3yf0DTjIHjZ8GaYk7nzcWKz7XGGSle5DEEIC4
	awVTXNzXNF1JKZqp/VimmnCfdiBwL5FU5aU1VL45IzNwvq/FCl5f2wyKkiPhDb5zjUncdhBIGOc
	qqxNemyGDzdoigxD10lXZoA5RqI9/MoFqRzoWTMmC3w=
X-Received: by 2002:a17:907:9348:b0:c46:cf73:bdf9 with SMTP id a640c23a62f3a-c526220a2f7mr586901466b.21.1796628477862;
        Sun, 06 Dec 2026 23:27:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.27.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:27:57 -0800 (PST)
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
Subject: [PATCH ath-next v2 02/10] wifi: ath11k: replace the RX buffer IDR with a table
Date: Mon,  7 Dec 2026 08:27:43 +0100
Message-ID: <20261207072751.1536114-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_232800_056692_C6F22481 
X-CRM114-Status: GOOD (  18.90  )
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

Every RX buffer gets an id from its ring's IDR when it is posted and
gives it back when it is reaped, so each received frame costs an
idr_alloc() and an idr_remove(), each a radix tree walk with node
allocation and freeing under the ring lock.

The ids a ring hands out are bounded by its size, so keep them in a table
indexed by id, with a stack of the free ones. Posting a buffer pops an id
and reaping it pushes the id back, both in constant time under the same
lock, and a lookup is an array index.

The table holds twice the ring size: a ring never has more buffers posted
than entries, plus the defragmented frames reinjected into the refill
ring. Id 0 stays unused, because the refill path treats it as invalid.
An id outside the table, or one the table does not hold, finds no buffer,
as an id unknown to the IDR did.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: rebased, no change.

 drivers/net/wireless/ath/ath11k/dp.c    |   9 +-
 drivers/net/wireless/ath/ath11k/dp.h    |  10 +-
 drivers/net/wireless/ath/ath11k/dp_rx.c | 214 ++++++++++++++++--------
 3 files changed, 155 insertions(+), 78 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.c b/drivers/net/wireless/ath/ath11k/dp.c
index be65d73b904b6..e29a49df2a424 100644
--- a/drivers/net/wireless/ath/ath11k/dp.c
+++ b/drivers/net/wireless/ath/ath11k/dp.c
@@ -897,16 +897,13 @@ void ath11k_dp_pdev_pre_alloc(struct ath11k_base *ab)
 		ar = ab->pdevs[i].ar;
 		dp = &ar->dp;
 		dp->mac_id = i;
-		idr_init(&dp->rx_refill_buf_ring.bufs_idr);
-		spin_lock_init(&dp->rx_refill_buf_ring.idr_lock);
+		spin_lock_init(&dp->rx_refill_buf_ring.bufs_lock);
 		atomic_set(&dp->num_tx_pending, 0);
 		init_waitqueue_head(&dp->tx_empty_waitq);
 		for (j = 0; j < ab->hw_params.num_rxdma_per_pdev; j++) {
-			idr_init(&dp->rx_mon_status_refill_ring[j].bufs_idr);
-			spin_lock_init(&dp->rx_mon_status_refill_ring[j].idr_lock);
+			spin_lock_init(&dp->rx_mon_status_refill_ring[j].bufs_lock);
 		}
-		idr_init(&dp->rxdma_mon_buf_ring.bufs_idr);
-		spin_lock_init(&dp->rxdma_mon_buf_ring.idr_lock);
+		spin_lock_init(&dp->rxdma_mon_buf_ring.bufs_lock);
 	}
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 357185e45ae66..e6e05eb256923 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -73,9 +73,13 @@ struct dp_srng {
 struct dp_rxdma_ring {
 	struct dp_srng refill_buf_ring;
 	struct page_pool *page_pool;
-	struct idr bufs_idr;
-	/* Protects bufs_idr */
-	spinlock_t idr_lock;
+	/* Buffers by the id their descriptor carries, and the ids not in use */
+	struct sk_buff **bufs;
+	u32 *free_ids;
+	u32 num_free;
+	u32 num_ids;
+	/* Protects bufs and free_ids */
+	spinlock_t bufs_lock;
 	int bufs_max;
 };
 
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 2ee062188294f..cf564502f7d32 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -341,6 +341,68 @@ static int ath11k_dp_purge_mon_ring(struct ath11k_base *ab)
 	return -ETIMEDOUT;
 }
 
+/*
+ * The ids a ring hands out, as a table indexed by id with a stack of the
+ * free ones: the descriptor cookie names the buffer directly. Id 0 is never
+ * handed out, because the refill path treats it as invalid. Callers of the
+ * id helpers hold bufs_lock.
+ */
+static int ath11k_dp_rx_bufs_init(struct dp_rxdma_ring *rx_ring)
+{
+	u32 num = rx_ring->bufs_max * 2 + 1;
+	u32 id;
+
+	rx_ring->bufs = kvcalloc(num, sizeof(*rx_ring->bufs), GFP_KERNEL);
+	rx_ring->free_ids = kvcalloc(num, sizeof(*rx_ring->free_ids),
+				     GFP_KERNEL);
+	if (!rx_ring->bufs || !rx_ring->free_ids) {
+		kvfree(rx_ring->bufs);
+		kvfree(rx_ring->free_ids);
+		rx_ring->bufs = NULL;
+		rx_ring->free_ids = NULL;
+		return -ENOMEM;
+	}
+
+	rx_ring->num_ids = num;
+	rx_ring->num_free = 0;
+	for (id = num; id-- > 1;)
+		rx_ring->free_ids[rx_ring->num_free++] = id;
+
+	return 0;
+}
+
+static int ath11k_dp_rx_buf_get_id(struct dp_rxdma_ring *rx_ring,
+				   struct sk_buff *skb)
+{
+	u32 id;
+
+	if (unlikely(!rx_ring->num_free))
+		return -ENOSPC;
+
+	id = rx_ring->free_ids[--rx_ring->num_free];
+	rx_ring->bufs[id] = skb;
+
+	return id;
+}
+
+static struct sk_buff *ath11k_dp_rx_buf_lookup(struct dp_rxdma_ring *rx_ring,
+					       u32 id)
+{
+	if (unlikely(id >= rx_ring->num_ids))
+		return NULL;
+
+	return rx_ring->bufs[id];
+}
+
+static void ath11k_dp_rx_buf_put_id(struct dp_rxdma_ring *rx_ring, u32 id)
+{
+	if (unlikely(id >= rx_ring->num_ids || !rx_ring->bufs[id]))
+		return;
+
+	rx_ring->bufs[id] = NULL;
+	rx_ring->free_ids[rx_ring->num_free++] = id;
+}
+
 static bool ath11k_dp_rx_buf_is_pp(struct sk_buff *skb)
 {
 	return skb->pp_recycle && skb->head_frag;
@@ -436,10 +498,9 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 				goto fail_free_skb;
 		}
 
-		spin_lock_bh(&rx_ring->idr_lock);
-		buf_id = idr_alloc(&rx_ring->bufs_idr, skb, 1,
-				   (rx_ring->bufs_max * 3) + 1, GFP_ATOMIC);
-		spin_unlock_bh(&rx_ring->idr_lock);
+		spin_lock_bh(&rx_ring->bufs_lock);
+		buf_id = ath11k_dp_rx_buf_get_id(rx_ring, skb);
+		spin_unlock_bh(&rx_ring->bufs_lock);
 		if (buf_id <= 0)
 			goto fail_dma_unmap;
 
@@ -464,9 +525,9 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	return req_entries - num_remain;
 
 fail_idr_remove:
-	spin_lock_bh(&rx_ring->idr_lock);
-	idr_remove(&rx_ring->bufs_idr, buf_id);
-	spin_unlock_bh(&rx_ring->idr_lock);
+	spin_lock_bh(&rx_ring->bufs_lock);
+	ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
+	spin_unlock_bh(&rx_ring->bufs_lock);
 fail_dma_unmap:
 	if (!rx_ring->page_pool)
 		dma_unmap_single(ab->dev, paddr, skb->len + skb_tailroom(skb),
@@ -507,9 +568,13 @@ static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
 	struct sk_buff *skb;
 	int buf_id;
 
-	spin_lock_bh(&rx_ring->idr_lock);
-	idr_for_each_entry(&rx_ring->bufs_idr, skb, buf_id) {
-		idr_remove(&rx_ring->bufs_idr, buf_id);
+	spin_lock_bh(&rx_ring->bufs_lock);
+	for (buf_id = 0; buf_id < rx_ring->num_ids; buf_id++) {
+		skb = rx_ring->bufs[buf_id];
+		if (!skb)
+			continue;
+
+		ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
 		/* TODO: Understand where internal driver does this dma_unmap
 		 * of rxdma_buffer.
 		 */
@@ -517,8 +582,13 @@ static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
 		dev_kfree_skb_any(skb);
 	}
 
-	idr_destroy(&rx_ring->bufs_idr);
-	spin_unlock_bh(&rx_ring->idr_lock);
+	kvfree(rx_ring->bufs);
+	kvfree(rx_ring->free_ids);
+	rx_ring->bufs = NULL;
+	rx_ring->free_ids = NULL;
+	rx_ring->num_ids = 0;
+	rx_ring->num_free = 0;
+	spin_unlock_bh(&rx_ring->bufs_lock);
 
 	if (rx_ring->page_pool) {
 		page_pool_destroy(rx_ring->page_pool);
@@ -578,6 +648,14 @@ static int ath11k_dp_rxdma_ring_buf_setup(struct ath11k *ar,
 	}
 
 	rx_ring->bufs_max = num_entries;
+	if (ath11k_dp_rx_bufs_init(rx_ring)) {
+		if (rx_ring->page_pool) {
+			page_pool_destroy(rx_ring->page_pool);
+			rx_ring->page_pool = NULL;
+		}
+		return -ENOMEM;
+	}
+
 	ath11k_dp_rxbufs_replenish(ar->ab, dp->mac_id, rx_ring, num_entries,
 				   ar->ab->hw_params.hal_params->rx_buf_rbm);
 	return 0;
@@ -2928,17 +3006,17 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 
 		ar = ab->pdevs[mac_id].ar;
 		rx_ring = &ar->dp.rx_refill_buf_ring;
-		spin_lock_bh(&rx_ring->idr_lock);
-		msdu = idr_find(&rx_ring->bufs_idr, buf_id);
+		spin_lock_bh(&rx_ring->bufs_lock);
+		msdu = ath11k_dp_rx_buf_lookup(rx_ring, buf_id);
 		if (unlikely(!msdu)) {
 			ath11k_warn(ab, "frame rx with invalid buf_id %d\n",
 				    buf_id);
-			spin_unlock_bh(&rx_ring->idr_lock);
+			spin_unlock_bh(&rx_ring->bufs_lock);
 			continue;
 		}
 
-		idr_remove(&rx_ring->bufs_idr, buf_id);
-		spin_unlock_bh(&rx_ring->idr_lock);
+		ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
+		spin_unlock_bh(&rx_ring->bufs_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
 		ath11k_dp_rx_unmap_buf(ab, msdu);
@@ -3116,10 +3194,9 @@ static struct sk_buff *ath11k_dp_rx_alloc_mon_status_buf(struct ath11k_base *ab,
 	if (unlikely(dma_mapping_error(ab->dev, paddr)))
 		goto fail_free_skb;
 
-	spin_lock_bh(&rx_ring->idr_lock);
-	*buf_id = idr_alloc(&rx_ring->bufs_idr, skb, 0,
-			    rx_ring->bufs_max, GFP_ATOMIC);
-	spin_unlock_bh(&rx_ring->idr_lock);
+	spin_lock_bh(&rx_ring->bufs_lock);
+	*buf_id = ath11k_dp_rx_buf_get_id(rx_ring, skb);
+	spin_unlock_bh(&rx_ring->bufs_lock);
 	if (*buf_id < 0)
 		goto fail_dma_unmap;
 
@@ -3188,9 +3265,9 @@ int ath11k_dp_rx_mon_status_bufs_replenish(struct ath11k_base *ab, int mac_id,
 	return req_entries - num_remain;
 
 fail_desc_get:
-	spin_lock_bh(&rx_ring->idr_lock);
-	idr_remove(&rx_ring->bufs_idr, buf_id);
-	spin_unlock_bh(&rx_ring->idr_lock);
+	spin_lock_bh(&rx_ring->bufs_lock);
+	ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
+	spin_unlock_bh(&rx_ring->bufs_lock);
 	dma_unmap_single(ab->dev, paddr, skb->len + skb_tailroom(skb),
 			 DMA_FROM_DEVICE);
 	dev_kfree_skb_any(skb);
@@ -3258,9 +3335,9 @@ ath11k_dp_rx_mon_buf_done(struct ath11k_base *ab, struct hal_srng *srng,
 
 	buf_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_BUF_ID, cookie);
 
-	spin_lock_bh(&rx_ring->idr_lock);
-	skb = idr_find(&rx_ring->bufs_idr, buf_id);
-	spin_unlock_bh(&rx_ring->idr_lock);
+	spin_lock_bh(&rx_ring->bufs_lock);
+	skb = ath11k_dp_rx_buf_lookup(rx_ring, buf_id);
+	spin_unlock_bh(&rx_ring->bufs_lock);
 
 	if (!skb)
 		return DP_MON_STATUS_NO_DMA;
@@ -3322,9 +3399,9 @@ static int ath11k_dp_rx_reap_mon_status_ring(struct ath11k_base *ab, int mac_id,
 		if (paddr) {
 			buf_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_BUF_ID, cookie);
 
-			spin_lock_bh(&rx_ring->idr_lock);
-			skb = idr_find(&rx_ring->bufs_idr, buf_id);
-			spin_unlock_bh(&rx_ring->idr_lock);
+			spin_lock_bh(&rx_ring->bufs_lock);
+			skb = ath11k_dp_rx_buf_lookup(rx_ring, buf_id);
+			spin_unlock_bh(&rx_ring->bufs_lock);
 
 			if (!skb) {
 				ath11k_warn(ab, "rx monitor status with invalid buf_id %d\n",
@@ -3366,9 +3443,9 @@ static int ath11k_dp_rx_reap_mon_status_ring(struct ath11k_base *ab, int mac_id,
 				if (reap_status == DP_MON_STATUS_NO_DMA)
 					continue;
 
-				spin_lock_bh(&rx_ring->idr_lock);
-				idr_remove(&rx_ring->bufs_idr, buf_id);
-				spin_unlock_bh(&rx_ring->idr_lock);
+				spin_lock_bh(&rx_ring->bufs_lock);
+				ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
+				spin_unlock_bh(&rx_ring->bufs_lock);
 
 				ath11k_dp_rx_unmap_buf(ab, skb);
 
@@ -3377,9 +3454,9 @@ static int ath11k_dp_rx_reap_mon_status_ring(struct ath11k_base *ab, int mac_id,
 				goto move_next;
 			}
 
-			spin_lock_bh(&rx_ring->idr_lock);
-			idr_remove(&rx_ring->bufs_idr, buf_id);
-			spin_unlock_bh(&rx_ring->idr_lock);
+			spin_lock_bh(&rx_ring->bufs_lock);
+			ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
+			spin_unlock_bh(&rx_ring->bufs_lock);
 			if (ab->hw_params.full_monitor_mode) {
 				ath11k_dp_rx_mon_update_status_buf_state(pmon, tlv);
 				if (paddr == pmon->mon_status_paddr)
@@ -3691,10 +3768,9 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 			return -ENOMEM;
 	}
 
-	spin_lock_bh(&rx_refill_ring->idr_lock);
-	buf_id = idr_alloc(&rx_refill_ring->bufs_idr, defrag_skb, 0,
-			   rx_refill_ring->bufs_max * 3, GFP_ATOMIC);
-	spin_unlock_bh(&rx_refill_ring->idr_lock);
+	spin_lock_bh(&rx_refill_ring->bufs_lock);
+	buf_id = ath11k_dp_rx_buf_get_id(rx_refill_ring, defrag_skb);
+	spin_unlock_bh(&rx_refill_ring->bufs_lock);
 	if (buf_id < 0) {
 		ret = -ENOMEM;
 		goto err_unmap_dma;
@@ -3748,9 +3824,9 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 	return 0;
 
 err_free_idr:
-	spin_lock_bh(&rx_refill_ring->idr_lock);
-	idr_remove(&rx_refill_ring->bufs_idr, buf_id);
-	spin_unlock_bh(&rx_refill_ring->idr_lock);
+	spin_lock_bh(&rx_refill_ring->bufs_lock);
+	ath11k_dp_rx_buf_put_id(rx_refill_ring, buf_id);
+	spin_unlock_bh(&rx_refill_ring->bufs_lock);
 err_unmap_dma:
 	if (!ath11k_dp_rx_buf_is_pp(defrag_skb))
 		dma_unmap_single(ab->dev, paddr,
@@ -3981,17 +4057,17 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 	u16 msdu_len;
 	u32 hal_rx_desc_sz = ar->ab->hw_params.hal_desc_sz;
 
-	spin_lock_bh(&rx_ring->idr_lock);
-	msdu = idr_find(&rx_ring->bufs_idr, buf_id);
+	spin_lock_bh(&rx_ring->bufs_lock);
+	msdu = ath11k_dp_rx_buf_lookup(rx_ring, buf_id);
 	if (!msdu) {
 		ath11k_warn(ar->ab, "rx err buf with invalid buf_id %d\n",
 			    buf_id);
-		spin_unlock_bh(&rx_ring->idr_lock);
+		spin_unlock_bh(&rx_ring->bufs_lock);
 		return -EINVAL;
 	}
 
-	idr_remove(&rx_ring->bufs_idr, buf_id);
-	spin_unlock_bh(&rx_ring->idr_lock);
+	ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
+	spin_unlock_bh(&rx_ring->bufs_lock);
 
 	ath11k_dp_rx_unmap_buf(ar->ab, msdu);
 
@@ -4427,17 +4503,17 @@ int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
 		ar = ab->pdevs[mac_id].ar;
 		rx_ring = &ar->dp.rx_refill_buf_ring;
 
-		spin_lock_bh(&rx_ring->idr_lock);
-		msdu = idr_find(&rx_ring->bufs_idr, buf_id);
+		spin_lock_bh(&rx_ring->bufs_lock);
+		msdu = ath11k_dp_rx_buf_lookup(rx_ring, buf_id);
 		if (!msdu) {
 			ath11k_warn(ab, "frame rx with invalid buf_id %d pdev %d\n",
 				    buf_id, mac_id);
-			spin_unlock_bh(&rx_ring->idr_lock);
+			spin_unlock_bh(&rx_ring->bufs_lock);
 			continue;
 		}
 
-		idr_remove(&rx_ring->bufs_idr, buf_id);
-		spin_unlock_bh(&rx_ring->idr_lock);
+		ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
+		spin_unlock_bh(&rx_ring->bufs_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
 		ath11k_dp_rx_unmap_buf(ab, msdu);
@@ -4551,17 +4627,17 @@ int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget)
 			buf_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_BUF_ID,
 					   msdu_cookies[i]);
 
-			spin_lock_bh(&rx_ring->idr_lock);
-			skb = idr_find(&rx_ring->bufs_idr, buf_id);
+			spin_lock_bh(&rx_ring->bufs_lock);
+			skb = ath11k_dp_rx_buf_lookup(rx_ring, buf_id);
 			if (!skb) {
 				ath11k_warn(ab, "rxdma error with invalid buf_id %d\n",
 					    buf_id);
-				spin_unlock_bh(&rx_ring->idr_lock);
+				spin_unlock_bh(&rx_ring->bufs_lock);
 				continue;
 			}
 
-			idr_remove(&rx_ring->bufs_idr, buf_id);
-			spin_unlock_bh(&rx_ring->idr_lock);
+			ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
+			spin_unlock_bh(&rx_ring->bufs_lock);
 
 			ath11k_dp_rx_unmap_buf(ab, skb);
 			dev_kfree_skb_any(skb);
@@ -5024,9 +5100,9 @@ u32 ath11k_dp_rx_mon_mpdu_pop(struct ath11k *ar, int mac_id,
 			buf_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_BUF_ID,
 					   msdu_list.sw_cookie[i]);
 
-			spin_lock_bh(&rx_ring->idr_lock);
-			msdu = idr_find(&rx_ring->bufs_idr, buf_id);
-			spin_unlock_bh(&rx_ring->idr_lock);
+			spin_lock_bh(&rx_ring->bufs_lock);
+			msdu = ath11k_dp_rx_buf_lookup(rx_ring, buf_id);
+			spin_unlock_bh(&rx_ring->bufs_lock);
 			if (!msdu) {
 				ath11k_dbg(ar->ab, ATH11K_DBG_DATA,
 					   "msdu_pop: invalid buf_id %d\n", buf_id);
@@ -5093,9 +5169,9 @@ u32 ath11k_dp_rx_mon_mpdu_pop(struct ath11k *ar, int mac_id,
 next_msdu:
 			pmon->mon_last_buf_cookie = msdu_list.sw_cookie[i];
 			rx_bufs_used++;
-			spin_lock_bh(&rx_ring->idr_lock);
-			idr_remove(&rx_ring->bufs_idr, buf_id);
-			spin_unlock_bh(&rx_ring->idr_lock);
+			spin_lock_bh(&rx_ring->bufs_lock);
+			ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
+			spin_unlock_bh(&rx_ring->bufs_lock);
 		}
 
 		ath11k_hal_rx_buf_addr_info_set(rx_link_buf_info, paddr, sw_cookie, rbm);
@@ -5649,17 +5725,17 @@ ath11k_dp_rx_full_mon_mpdu_pop(struct ath11k *ar,
 			buf_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_BUF_ID,
 					   msdu_list.sw_cookie[i]);
 
-			spin_lock_bh(&rx_ring->idr_lock);
-			msdu = idr_find(&rx_ring->bufs_idr, buf_id);
+			spin_lock_bh(&rx_ring->bufs_lock);
+			msdu = ath11k_dp_rx_buf_lookup(rx_ring, buf_id);
 			if (!msdu) {
 				ath11k_dbg(ar->ab, ATH11K_DBG_DATA,
 					   "full mon msdu_pop: invalid buf_id %d\n",
 					    buf_id);
-				spin_unlock_bh(&rx_ring->idr_lock);
+				spin_unlock_bh(&rx_ring->bufs_lock);
 				goto next_msdu;
 			}
-			idr_remove(&rx_ring->bufs_idr, buf_id);
-			spin_unlock_bh(&rx_ring->idr_lock);
+			ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
+			spin_unlock_bh(&rx_ring->bufs_lock);
 
 			rxcb = ATH11K_SKB_RXCB(msdu);
 			if (!rxcb->unmapped) {
-- 
2.53.0


