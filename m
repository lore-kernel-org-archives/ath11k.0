Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3E7606A321
	for <ath11k@archiver.kernel.org>; Mon,  7 Dec 2026 07:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yHwP7SuQ;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=0F3fw9QN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Dddj6CFiPLkTRQvz+rL5PPgWrjk7Z6G4Dd59cytJi+Q=; b=yHwP7SuQshWoWU
	oOOAtSkIUSNLyVZvfZtlPHfJbEjNMWlUsfkG8wkJvDz5bz7IlKJunO+qSndkVT/Xas4QfrSw2/Knd
	7twOx3lKt1F5q0DsQ9UVxu3cYYNI1NnEjCXC2k0BF/MFHqy/sbL0lflm2kwo3GoaRDofbwwI0qWsL
	fQGXF0aZDwm/iSyyc6d+wVYFh0DrrBJlbMqdi8A6f26ZCEyFxgs9r/z0w4h53LBXl+0bzQm0+XdlZ
	HsqQQ3RYmkscth+0PlFItvRKTPc23hmNaiNZ9jB8QozfYDiwsUL2lDuZYDh13XDZb8Pw/SwNe9GoX
	w/iSVqoU0WFXVTX0LRJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT90-00000004mnu-3H3Q;
	Mon, 07 Dec 2026 07:28:22 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT8u-00000004md5-2sSh
	for ath11k@lists.infradead.org;
	Mon, 07 Dec 2026 07:28:16 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c554de631e7so142169266b.2
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 23:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628491; x=1797233291; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dddj6CFiPLkTRQvz+rL5PPgWrjk7Z6G4Dd59cytJi+Q=;
        b=0F3fw9QNuWPnQeHMNPiEm4xVQPxFgQDerwWghfXHKiCbVsa6GCLhtveSWZvG0bE6bW
         l/zEloCmeeoO1+igC4LJ1IbjVjo4SHE8xyIFQe0ZR5ELJkTCJU4nNf7xAL7qiFIkQsfU
         p6Z7+O4tGGD3tZW+ye7zSOF48/yZBz6XKrUwBfAKqvgeudu9ebSOysUvW+lOHNcio5lw
         ENSGwAiAjeR0Q8bzu4iCb6PZ1+rOPrjlJwKYFI6QHsnWhf89d8FA/jSBagiytMsYvdXF
         R4HAcgXtsJIYd/sHA4685tz0udJqVdgImOLbquJxGbmCxY6qGmuLNTlx89rL/hcp1UDx
         7clg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628491; x=1797233291;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dddj6CFiPLkTRQvz+rL5PPgWrjk7Z6G4Dd59cytJi+Q=;
        b=T7EBe2ONY35uOpyjxjFnBq14CJPh+dbC8qNH5YxbXM+6fI6OjtxPV3JMDGNF8wQ0O6
         AkARm5f155HIs5YzsdxxWag4/48fbD5MrDSNZw8Hn3XmaApc0N49zevk4dREb9XGjYzd
         tMlqZthuLNKIlMPR277Xh2XdUBqR87ULouiAFSpe8w9rhrjGt1OTGXTw3qHiRoM2gARG
         IOd54Kt0sO59vTq+bFUZv6KYBYaVmh6JQMpNjI2Zl1C1M5YrPnYWoAAahPWF7U3gzFZz
         Lo86AYaPUIv9gzbuB9Q4dYAC08ObvG+uyavLVz5G/n/FX/AhlwBasUnQYDeGzzMe1wML
         krMQ==
X-Gm-Message-State: AB4q+uGL821uA999nAVdMHNbKnVQKGAnt5ssPBeWidQEWukt4GfpWBjk
	1QW+akUzZ1c2RBEYSQ/89svBHWJ2Phnz3B82PLkS7EfM/3fg2QKxMXQJy7AM8cKpvQ==
X-Gm-Gg: AZFdTZcpfG5smtICaTDY9Z9M1uq35Iwt8XCBgE+qJekf3gJL8JFbqzbXHDTIbvg6+x+
	dzODep9m9iDXsadenuDDgD0cSpC9fs42PWd9rTMB/bFAHhl19oXOA04GWI2LZHmjcs7pbHbBeuw
	FevgMxECSKiNqDR/NeIinjYXim/PJAmY/UcC9eGNyNO4eTKbqhQne+wgYVK+hpgWYMdKOhZBGXH
	0geFYLEIOUgmIHpTAd/FM4JX1SHrBknicVTxQemQI79c3lhDE+YvpmYxmakzbcH40dAsB+69CUP
	AN6Cy7qUmB6JJ0tWO1E8uijjVvrAN1SNjcbZ/Jd3jZB0Fai67g3WIOOIpmdhY1AoZJGjLMvBHSe
	fNon2BcCVf+ZlSKuat7efG4fjNOesYm8sMtY2dIkDO70u64l0XDg7PNyEBQKXtd/KQpgUxB96V/
	SEN1lZWk37w6dRXB9JrfdQESseDSuYL3654D2L14qGAgeltIsY4zr2F2R7s/Fe9IcbhVpPqTTPv
	Xu0RfB96uy2yrozHsXtsXHSRMibeQpMinG9x2pn0ied8QUWDHYPRwogEMTvfdR4zrYoJk6nJKhH
	UCAdLkLNx41T7+7Ta7+gVxk1eeifxx0v/WuSOPxTw1TwhMN0ibGQdw8JmQh4ZYL+JJoJ/aTanGF
	uXsrq+USvUnqQZvvYKGhWiSF5TxO7QIL8ynCagun+hITmJmkUwlFORaWt/+UikudEDpWeBhnj43
	IMVdB7HifxVFEDRa7dJ7sXYDiNi7+iP9Gw6wP1IZSEbtm8jYcFMwDuof9meI1HTk0NsB6HfLW0d
	XJcyLqFY1HAebwqznnGPkcTbuIEjOBj/ppdmsAa3Ug/XzWhDoDgrVHInG6RP1m3NOZexvTIRVsk
	0HwskPRD5Ztwo8XFs43AlpPOR7Kd2y4nu9zlQj9+PrU=
X-Received: by 2002:a17:907:1c93:b0:c55:410f:73a8 with SMTP id a640c23a62f3a-c55410f77cfmr271025866b.13.1796628491001;
        Sun, 06 Dec 2026 23:28:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.28.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:10 -0800 (PST)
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
Subject: [PATCH ath-next v2 10/10] wifi: ath11k: give the refill buffers their ids a chunk at a time
Date: Mon,  7 Dec 2026 08:27:51 +0100
Message-ID: <20261207072751.1536114-11-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_232812_801178_E771032A 
X-CRM114-Status: GOOD (  18.10  )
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

The refill takes the buffer table lock of the refill ring once per
buffer, and the cache line of the lock moves between the CPUs of the REO
rings, whose reaps take it for every frame: in a profile of bridged
uplink at 850 Mbit/s (IPQ8074, one run) the compare-and-swap of that
spin_lock() in ath11k_dp_rxbufs_replenish() takes 0.84 % of all samples.

Allocate the buffers of a chunk of up to 16 first, outside the lock, and
give them their ids under one hold of it. A buffer that gets no id or no
ring entry goes back and ends the refill with what is on the ring, as an
allocation failure does. The reaps still hold the lock for one table
entry at a time, so they wait at most for 16 id operations.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/dp_rx.c | 142 +++++++++++++++---------
 1 file changed, 92 insertions(+), 50 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index b00c902819227..ffdd0bd43c403 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -442,12 +442,65 @@ static struct sk_buff *ath11k_dp_rx_pp_alloc_skb(struct dp_rxdma_ring *rx_ring)
 	return skb;
 }
 
+/*
+ * The refill takes buffer ids for this many buffers under one hold of the
+ * buffer table lock, which the reaps of every REO ring take too.
+ */
+#define ATH11K_DP_RX_REFILL_CHUNK	16
+
+/* A buffer for the refill of @rx_ring and the address the device writes it at */
+static struct sk_buff *ath11k_dp_rx_refill_alloc(struct ath11k_base *ab,
+						 struct dp_rxdma_ring *rx_ring,
+						 dma_addr_t *paddr)
+{
+	struct sk_buff *skb;
+
+	if (rx_ring->page_pool) {
+		skb = ath11k_dp_rx_pp_alloc_skb(rx_ring);
+		if (skb)
+			*paddr = ath11k_dp_rx_pp_dma_addr(skb);
+		return skb;
+	}
+
+	skb = dev_alloc_skb(DP_RX_BUFFER_SIZE + DP_RX_BUFFER_ALIGN_SIZE);
+	if (!skb)
+		return NULL;
+
+	if (!IS_ALIGNED((unsigned long)skb->data, DP_RX_BUFFER_ALIGN_SIZE))
+		skb_pull(skb, PTR_ALIGN(skb->data, DP_RX_BUFFER_ALIGN_SIZE) -
+			      skb->data);
+
+	*paddr = dma_map_single(ab->dev, skb->data,
+				skb->len + skb_tailroom(skb), DMA_FROM_DEVICE);
+	if (dma_mapping_error(ab->dev, *paddr)) {
+		dev_kfree_skb_any(skb);
+		return NULL;
+	}
+
+	return skb;
+}
+
+/* Frees a buffer ath11k_dp_rx_refill_alloc() gave that is not on the ring */
+static void ath11k_dp_rx_refill_free(struct ath11k_base *ab,
+				     struct dp_rxdma_ring *rx_ring,
+				     struct sk_buff *skb, dma_addr_t paddr)
+{
+	if (!rx_ring->page_pool)
+		dma_unmap_single(ab->dev, paddr, skb->len + skb_tailroom(skb),
+				 DMA_FROM_DEVICE);
+	dev_kfree_skb_any(skb);
+}
+
 /* Returns number of Rx buffers replenished */
 int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 			       struct dp_rxdma_ring *rx_ring,
 			       int req_entries,
 			       enum hal_rx_buf_return_buf_manager mgr)
 {
+	struct sk_buff *skbs[ATH11K_DP_RX_REFILL_CHUNK];
+	dma_addr_t paddrs[ATH11K_DP_RX_REFILL_CHUNK];
+	int ids[ATH11K_DP_RX_REFILL_CHUNK];
+	int n, got, ided, i, j;
 	struct hal_srng *srng;
 	u32 *desc;
 	struct sk_buff *skb;
@@ -473,70 +526,59 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	num_remain = req_entries;
 
 	while (num_remain > 0) {
-		if (rx_ring->page_pool) {
-			skb = ath11k_dp_rx_pp_alloc_skb(rx_ring);
-			if (!skb)
-				break;
-
-			paddr = ath11k_dp_rx_pp_dma_addr(skb);
-		} else {
-			skb = dev_alloc_skb(DP_RX_BUFFER_SIZE +
-					    DP_RX_BUFFER_ALIGN_SIZE);
+		n = min(num_remain, ATH11K_DP_RX_REFILL_CHUNK);
+		for (got = 0; got < n; got++) {
+			skb = ath11k_dp_rx_refill_alloc(ab, rx_ring, &paddr);
 			if (!skb)
 				break;
-
-			if (!IS_ALIGNED((unsigned long)skb->data,
-					DP_RX_BUFFER_ALIGN_SIZE)) {
-				skb_pull(skb,
-					 PTR_ALIGN(skb->data,
-						   DP_RX_BUFFER_ALIGN_SIZE) -
-					 skb->data);
-			}
-
-			paddr = dma_map_single(ab->dev, skb->data,
-					       skb->len + skb_tailroom(skb),
-					       DMA_FROM_DEVICE);
-			if (dma_mapping_error(ab->dev, paddr))
-				goto fail_free_skb;
+			skbs[got] = skb;
+			paddrs[got] = paddr;
 		}
 
 		/* bottom halves are off with the ring lock */
 		spin_lock(&rx_ring->bufs_lock);
-		buf_id = ath11k_dp_rx_buf_get_id(rx_ring, skb);
+		for (ided = 0; ided < got; ided++) {
+			buf_id = ath11k_dp_rx_buf_get_id(rx_ring, skbs[ided]);
+			if (buf_id <= 0)
+				break;
+			ids[ided] = buf_id;
+		}
 		spin_unlock(&rx_ring->bufs_lock);
-		if (buf_id <= 0)
-			goto fail_dma_unmap;
-
-		desc = ath11k_hal_srng_src_get_next_entry(ab, srng);
-		if (!desc)
-			goto fail_idr_remove;
-
-		ATH11K_SKB_RXCB(skb)->paddr = paddr;
 
-		cookie = FIELD_PREP(DP_RXDMA_BUF_COOKIE_PDEV_ID, mac_id) |
-			 FIELD_PREP(DP_RXDMA_BUF_COOKIE_BUF_ID, buf_id);
+		for (i = 0; i < ided; i++) {
+			desc = ath11k_hal_srng_src_get_next_entry(ab, srng);
+			if (!desc)
+				break;
 
-		num_remain--;
+			ATH11K_SKB_RXCB(skbs[i])->paddr = paddrs[i];
 
-		ath11k_hal_rx_buf_addr_info_set(desc, paddr, cookie, mgr);
-	}
+			cookie = FIELD_PREP(DP_RXDMA_BUF_COOKIE_PDEV_ID, mac_id) |
+				 FIELD_PREP(DP_RXDMA_BUF_COOKIE_BUF_ID, ids[i]);
 
-	ath11k_hal_srng_access_end(ab, srng);
+			num_remain--;
 
-	spin_unlock_bh(&srng->lock);
+			ath11k_hal_rx_buf_addr_info_set(desc, paddrs[i], cookie,
+							mgr);
+		}
 
-	return req_entries - num_remain;
+		/*
+		 * A buffer that got no id or no ring entry goes back, and the
+		 * refill ends with what is on the ring.
+		 */
+		if (i < got) {
+			spin_lock(&rx_ring->bufs_lock);
+			for (j = i; j < ided; j++)
+				ath11k_dp_rx_buf_put_id(rx_ring, ids[j]);
+			spin_unlock(&rx_ring->bufs_lock);
+			for (j = i; j < got; j++)
+				ath11k_dp_rx_refill_free(ab, rx_ring, skbs[j],
+							 paddrs[j]);
+			break;
+		}
 
-fail_idr_remove:
-	spin_lock(&rx_ring->bufs_lock);
-	ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
-	spin_unlock(&rx_ring->bufs_lock);
-fail_dma_unmap:
-	if (!rx_ring->page_pool)
-		dma_unmap_single(ab->dev, paddr, skb->len + skb_tailroom(skb),
-				 DMA_FROM_DEVICE);
-fail_free_skb:
-	dev_kfree_skb_any(skb);
+		if (got < n)
+			break;
+	}
 
 	ath11k_hal_srng_access_end(ab, srng);
 
-- 
2.53.0


