Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC99606A684
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 03:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JlWKGING;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rj9Ws6rr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mjTsN2Jzns+nbbjIBVbMarfmUIQGYI/8aEvFnKfOsQI=; b=JlWKGINGDUBTxo
	s7XsDaDtQAsrSpCjPrleaXKcbTu4kYNJ+N9QSmqmlWKBr8UWaDuXiE32RwOl506A7oTeMVg07Srr4
	RLcrB/ndQThYeTnJ6BhGr0Av5HWB2LsJU3SKt0E17j3zW8L1zy0aOWz11z6RmpnouEZv01CGsAcv9
	KLBEFOktiEiLbde1oUTMGWp7pyQOPuJin8zWg67/U6xgWQfWmM0h66B8FhuaxrKwFgwaurznSGO9m
	mT/A2cOrBx4wy9nO+I2+v5A49DitUzfcoH0QKpAthEdieHf9fywqYTUvSXCvAbuQDo1dzTSyNztr7
	VzGwGSGqGeW6eNEJHMtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCiS-0000000C2xL-32jI;
	Wed, 23 Dec 2026 03:08:36 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCiJ-0000000C2uN-0MHz
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 03:08:35 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so1136493f8f.2
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 19:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797995305; x=1798600105; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mjTsN2Jzns+nbbjIBVbMarfmUIQGYI/8aEvFnKfOsQI=;
        b=rj9Ws6rr9Rs/wIkC0syGvZw41QgUOYagoKMaE85L1t4oSYOyItiHx73kAg14UmAkJs
         p0SojrpbFA8oy88F3oC4xoo4TK6ZvrnDj+RodNuBYKx/TfC59pnkNxL1ofw6W2UhP371
         xN+4Kvp7qkreASolC44bytRrRS5CMiiKUGO50zqTgDT51lREZhP3pWaEWrJXgao56pHI
         6FpBffA5Zu0Z0jOqEt1HZMZm02U/jfTZmKtFBWHfgnaxn8GQlqkroAhDrLuO0aqj4qRe
         0Iq9h9obd/BXtg2nAMT0d8uZbYNEHZHDusviajEJAuDQW3HII4qHQWo/32g0eDntjTkB
         Ou1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797995305; x=1798600105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mjTsN2Jzns+nbbjIBVbMarfmUIQGYI/8aEvFnKfOsQI=;
        b=1VkQ0bTkNbdAQHZzDfcXOW8iJ4mTPJtkMtFKtTrCsEbLS23CX7XSiXRGGlZbFGuExv
         IE+3VHbcTHwbwFwjNKn3RQChn3e+EHjosNy54iifiCljJHf6GgmwScoWEIbYcybEcKnI
         4Z4AzHcdJmFj/khPDmD318druT3fkvHRt/txoLHpzPp9/Lo3KoXsTelL0k6yuiug1+In
         lsj6GcAi741vY1vpJYMHPhHg+A6kK9BAhRXbDyEMB8O5Z4UeaUtWq+dAv3xkqVxUMuVh
         6lOzdVPwKYftObRIHk5spmVJf8xG8EndnGhWWox9KS2hKYe9wpBIwDd5NiOzdyi1uKo0
         Llng==
X-Forwarded-Encrypted: i=1; AL+hErGXixmg7e5elmmNYHczBw//2SsVQk8MxdTLxMb2R4CNX494wkCms9TKUEnX5ep22YDKskaPgjc=@lists.infradead.org
X-Gm-Message-State: AB4q+uGWnF1CAtTznAVgCjdgv1OXOy9QwkAwheAB/G6OQ/sFXqtTnFKN
	b+P2XgTC9uRau4LUOHU5Zu76Pwn+nLrm7EUsO3rb5CNPFPilg6VISFiQNGAqQP4a3sGPqRqNGkk
	SyBBBFUn3
X-Gm-Gg: AZFdTZeRAz9LzzU/J687QrO9edN8mbdQHFG8a+98qgxDDTRgoqjS+Jhkf8jCN7eRF8t
	e1x1+gtfnHJuNZ9eESjDovhh6MI5qPd+eknQqylm0GBK82oicoedKEMVbVlOG3qjq6c5BigM8EC
	Bxt39MrNcO28Y2F++U58m4y+jLHVJAnZ//j/tSMUUS5nxfUS/3jemH6kEhMNt+lw+E9O2OykM7z
	azKYtB1dXI/QolpXQ1z8k07PEP+y0WWIZzkaF8vnfcf1Spk8gSHe99AXCI6+/FhMjdH062fiCTX
	kEVuiad1ngjPYDMUTZ8f7a97CH/6QYuYQtfemhEeB/c+dw46IrffgHveDPJZIluTh7DeCkyARZq
	BRgrz9rgKD0n/rE8l2Ild8zjrleEpao7ZlHfLoaLvIw6kt+lPzUAiSrQQFJyOSrJdu7MN6tkWy8
	1W0G6eT77djC6XPsUwTk07izu7Jp3WzMDHmLZ68ECQLiML9DjTJOG/1LpYgQD8MktNKJQVXZcmO
	i39wq70g7hxNxMVCKPU89ppGP29yPCcM3b8ZuF5XfbwT+JKf+huA1BgJnu0CjupnQ2LgNYpUtx0
	8AScDF5Xtk9Z1eaZ430W4wi0+piyxV25+BJAYrrInwN/lfFI8OEtW0XD6kJZrE4Wpl16U62Mvbs
	XXBLAbb+lPIsAOzLdchZYgu+21SHntbkh4qe9k0zvm3QFQASBFsJ7zNnDqC5pEjsX1SS9sGZhDf
	pPkeWiGDqYi5ozBIswl04YYZtEBDKdd1cQwzg5BMnjY3eYKZMHr4r0P9yVp6Jq7vAW5VMNpKfOh
	7sOUMI+u8LV3yv2XRU5Lh99LRn8OGZX/4CLvQfqTa3IAJRQJFT7mDevjpIMBCFinXI3xgJqKUlB
	2ZaEUdfrNVAmcZI9WAFHqR8pUwYIfL9AdQ==
X-Received: by 2002:a17:907:9410:b0:c55:6192:70f4 with SMTP id a640c23a62f3a-c59ea941641mr290735566b.38.1797994878421;
        Tue, 22 Dec 2026 19:01:18 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:18 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 12/15] wifi: ath11k: fix the DMA direction of a reinjected RX buffer
Date: Wed, 23 Dec 2026 04:00:46 +0100
Message-ID: <66bccf201d1d1d98ad18719868f60848dfe96513.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_190827_175803_7B329832 
X-CRM114-Status: GOOD (  11.62  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A defragmented MPDU is mapped DMA_TO_DEVICE when it is handed back to the
REO, and unmapped DMA_FROM_DEVICE like any other RX buffer. The DMA API
requires the same direction for both, and CONFIG_DMA_API_DEBUG reports the
unmap.

The host writes the buffer before the REO reads it, and reads it again
afterwards. Map and unmap it DMA_BIDIRECTIONAL; is_frag marks it.

Lorenzo Bianconi posted the same fix for ath12k (Link below).

Fixes: 86a03dad0f5a ("ath11k: Change DMA_FROM_DEVICE to DMA_TO_DEVICE when map reinjected packets")
Link: https://lore.kernel.org/all/20261115-ath12k-fix-dma-mapping-for-reinject-packets-v4-1-27efef2890f8@oss.qualcomm.com/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 46 ++++++++++---------------
 1 file changed, 18 insertions(+), 28 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 7188aad8d958b..426ba22c6de93 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -433,6 +433,15 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	return req_entries - num_remain;
 }
 
+/* is_frag: mapped by ath11k_dp_rx_h_defrag_reo_reinject() */
+static void ath11k_dp_rx_unmap_buf(struct ath11k_base *ab, struct sk_buff *skb)
+{
+	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(skb);
+
+	dma_unmap_single(ab->dev, rxcb->paddr, skb->len + skb_tailroom(skb),
+			 rxcb->is_frag ? DMA_BIDIRECTIONAL : DMA_FROM_DEVICE);
+}
+
 static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
 					 struct dp_rxdma_ring *rx_ring)
 {
@@ -445,8 +454,7 @@ static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
 		/* TODO: Understand where internal driver does this dma_unmap
 		 * of rxdma_buffer.
 		 */
-		dma_unmap_single(ar->ab->dev, ATH11K_SKB_RXCB(skb)->paddr,
-				 skb->len + skb_tailroom(skb), DMA_FROM_DEVICE);
+		ath11k_dp_rx_unmap_buf(ar->ab, skb);
 		dev_kfree_skb_any(skb);
 	}
 
@@ -2839,9 +2847,7 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 		spin_unlock_bh(&rx_ring->idr_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
-		dma_unmap_single(ab->dev, rxcb->paddr,
-				 msdu->len + skb_tailroom(msdu),
-				 DMA_FROM_DEVICE);
+		ath11k_dp_rx_unmap_buf(ab, msdu);
 
 		num_buffs_reaped[mac_id]++;
 
@@ -3579,7 +3585,7 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 
 	paddr = dma_map_single(ab->dev, defrag_skb->data,
 			       defrag_skb->len + skb_tailroom(defrag_skb),
-			       DMA_TO_DEVICE);
+			       DMA_BIDIRECTIONAL);
 	if (dma_mapping_error(ab->dev, paddr))
 		return -ENOMEM;
 
@@ -3645,7 +3651,7 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 	spin_unlock_bh(&rx_refill_ring->idr_lock);
 err_unmap_dma:
 	dma_unmap_single(ab->dev, paddr, defrag_skb->len + skb_tailroom(defrag_skb),
-			 DMA_TO_DEVICE);
+			 DMA_BIDIRECTIONAL);
 	return ret;
 }
 
@@ -3866,7 +3872,6 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 	struct ath11k_pdev_dp *dp = &ar->dp;
 	struct dp_rxdma_ring *rx_ring = &dp->rx_refill_buf_ring;
 	struct sk_buff *msdu;
-	struct ath11k_skb_rxcb *rxcb;
 	struct hal_rx_desc *rx_desc;
 	u8 *hdr_status;
 	u16 msdu_len;
@@ -3887,10 +3892,7 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 	idr_remove(&rx_ring->bufs_idr, buf_id);
 	spin_unlock_bh(&rx_ring->idr_lock);
 
-	rxcb = ATH11K_SKB_RXCB(msdu);
-	dma_unmap_single(ar->ab->dev, rxcb->paddr,
-			 msdu->len + skb_tailroom(msdu),
-			 DMA_FROM_DEVICE);
+	ath11k_dp_rx_unmap_buf(ar->ab, msdu);
 
 	if (drop) {
 		dev_kfree_skb_any(msdu);
@@ -4334,9 +4336,7 @@ int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
 		spin_unlock_bh(&rx_ring->idr_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
-		dma_unmap_single(ab->dev, rxcb->paddr,
-				 msdu->len + skb_tailroom(msdu),
-				 DMA_FROM_DEVICE);
+		ath11k_dp_rx_unmap_buf(ab, msdu);
 
 		num_buffs_reaped[mac_id]++;
 		total_num_buffs_reaped++;
@@ -4404,7 +4404,6 @@ int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget)
 	u32 msdu_cookies[HAL_NUM_RX_MSDUS_PER_LINK_DESC];
 	enum hal_rx_buf_return_buf_manager rbm;
 	enum hal_reo_entr_rxdma_ecode rxdma_err_code;
-	struct ath11k_skb_rxcb *rxcb;
 	struct sk_buff *skb;
 	struct hal_reo_entrance_ring *entr_ring;
 	void *desc;
@@ -4459,10 +4458,7 @@ int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget)
 			idr_remove(&rx_ring->bufs_idr, buf_id);
 			spin_unlock_bh(&rx_ring->idr_lock);
 
-			rxcb = ATH11K_SKB_RXCB(skb);
-			dma_unmap_single(ab->dev, rxcb->paddr,
-					 skb->len + skb_tailroom(skb),
-					 DMA_FROM_DEVICE);
+			ath11k_dp_rx_unmap_buf(ab, skb);
 			dev_kfree_skb_any(skb);
 
 			num_buf_freed++;
@@ -4933,10 +4929,7 @@ u32 ath11k_dp_rx_mon_mpdu_pop(struct ath11k *ar, int mac_id,
 			}
 			rxcb = ATH11K_SKB_RXCB(msdu);
 			if (!rxcb->unmapped) {
-				dma_unmap_single(ar->ab->dev, rxcb->paddr,
-						 msdu->len +
-						 skb_tailroom(msdu),
-						 DMA_FROM_DEVICE);
+				ath11k_dp_rx_unmap_buf(ar->ab, msdu);
 				rxcb->unmapped = 1;
 			}
 			if (drop_mpdu) {
@@ -5565,10 +5558,7 @@ ath11k_dp_rx_full_mon_mpdu_pop(struct ath11k *ar,
 
 			rxcb = ATH11K_SKB_RXCB(msdu);
 			if (!rxcb->unmapped) {
-				dma_unmap_single(ar->ab->dev, rxcb->paddr,
-						 msdu->len +
-						 skb_tailroom(msdu),
-						 DMA_FROM_DEVICE);
+				ath11k_dp_rx_unmap_buf(ar->ab, msdu);
 				rxcb->unmapped = 1;
 			}
 			if (drop_mpdu) {
-- 
2.53.0


