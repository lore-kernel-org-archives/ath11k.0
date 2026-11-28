Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C8D60A2622
	for <ath11k@archiver.kernel.org>; Sat, 28 Nov 2026 23:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=se/WDM5E;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AgTuWPsE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lHrhLYVVVzSdzjn/EHynyR072Ur9UYQhAQAFbdcbGBk=; b=se/WDM5EH6njvm
	LS29EKOYIRFm5jQtw1S6dJQbMzAnLcojkf709t1R9tqOteb/0R67hDtFdt5wjLrtDQbu0Pl8Ejrn5
	uw8X2Xxbgy5fV7OQorui1hoN1zMde1uz2qVywIr6LEbJEJbsC8Wgxoo4zwINtwCEbZG1KWg/pfowm
	P7aSQpOvNshaeGP3aaOfuEUn6+bqbyYnxW0azcakxOtfExr6z8EzEbfADFyF2huyM1P6l3nCl8QiE
	GxAPa8iwzLMjZ0Cxlao4cghDEXl7DD3sgec+jEY6dnWoQlpp1a0RS3Wo7qO9WqIazyZECCYwJ2nEZ
	aFgUfkkzgSruQaegYRIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXS2A-00000001KAE-1lT1;
	Sat, 28 Nov 2026 23:40:46 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXS27-00000001K7k-1LPy
	for ath11k@lists.infradead.org;
	Sat, 28 Nov 2026 23:40:45 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so7454795a12.1
        for <ath11k@lists.infradead.org>; Sat, 28 Nov 2026 15:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909241; x=1796514041; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lHrhLYVVVzSdzjn/EHynyR072Ur9UYQhAQAFbdcbGBk=;
        b=AgTuWPsELHQ0FMjj4jmwhK81W2D6/Su8rLk6qT5mxB7R42Q48xM7rksxa1tl43iBYw
         QwhRT/XAr/KHCv7N28tL3gShfU12ktRCr6AXKbxA4MiQ/O+8D2JSJrjOIfxzf6DC0Kmt
         N7TwHiIPu6ULT8KxWQbQRuGNYJd+e16IWIhW2RBZ5awsUFcX8OK82F4n+uXxn31WJ/VP
         G9x7oHK4rzfhFnH7drI9LypDcFDbJQEehGa9ehnxnSXaIWJa/m/6EkcqDsBh33CW0nV3
         SmKT//0CnGrr6MMtR9L/c5z45PBZm01Lat0QxM51Af20b8rIFirwYNNrsMrxdq5hIB3+
         SLzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909241; x=1796514041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lHrhLYVVVzSdzjn/EHynyR072Ur9UYQhAQAFbdcbGBk=;
        b=Ni4+7pP54lKkXz9IN//B6DPTTlgy7YKOQLJBTKSRmV56rE8b40WHGFBcJB9Gh34Tvz
         vgrkOlZwoQAixfw7om/P6HRP0f0Wdj5bX/gHRO/hlVWSLEuFurzFfUWyu21i37w7xtu+
         +aRv7SqPXosfPpu4h32OFp3h0nYrsqQCvs1gwqELg7GaOQcnZPb+Qn1u/rQd3VB00yOT
         MgSEvF1ax99dJCulemfJJxfL1vGVECvEqKoi1EHVc9fWLdeMGR6dySlhHhIp+VVbApNi
         X0fKW+Y+WSP1u+YmwIISFxK0N/HXr/uWigJiPpt7npnMcrXEBmdYNOxvaXa/a3F+rXkm
         GUcQ==
X-Forwarded-Encrypted: i=1; AL+hErF174UoGOG7BZ0Hn3J0QQXKPP7CxNSN5uRjYgzEcvPxBubb9F6DUtsK0gSGSCvuMSiJdrrx9R4=@lists.infradead.org
X-Gm-Message-State: APuU4Z9qt7mI+BKGtqNB64g6yUBh5fH2xQwoBqATG0gEG2iiRSds26+4
	69LON4DxoqwUAgtdWKkAJCABKK9S0/MV3cDP4qdIqvF29/OWs64qv4PLO+bwFHfilw==
X-Gm-Gg: AZFdTZfYfT5MxQqeAY2OFCwrN/urVb8gjeZn2VnDMt7KVubmaKYA8Nl6ZyejiIlVYOZ
	i613imh10LLFZ8/g8q0vOmvWgg5rSns5oOj4eeMr94LRI4HQMwXDGYbFJdSxQOdoULzHvDC2Vpx
	BxauIQPHpEdDZuHnsi1TW82qkd8mLWpYo6k1sCtL4J2sJhLrNqe8Mg1kW1qSAHlmdag3givnqeJ
	XEXItdviM1oVG2TcxhRhB9CIIlAfLDwjqkaMImP8x3+dmvpNjn01Ad4xG9v8eSRxFPLZ4+D7WI3
	w+bMsCXLHBEL0ujpZFrFGl5yvNndirFElMzGeZ6Ft7RhFay8Cd6B0i9ivEGiIMK8mk/wl4/WGvr
	daALaYi72yGaocFVeb+sxXZ5ODISu4pkJHWjL5DIE57SRk0cqLKOZ/BC0QBNZ621ejEJL6JJAB5
	px/rdKn5aT8oC3HCAAWe1lqDIVUhPkQP83KDzCUSqNsgP4jZPYcQsMqbCnh9LghiELEF7/6SZtj
	Db8dTDyf+23V7OX1KfcXucFXewwycwZw7noLqZX6bBoDJlULOY3ZsFmfSMdZpKZ2mryxZGjJ2m2
	LbR3JfFAfzCuDZKsAey2qjidiS+7hTIxsKykqld6K1DguDVDDN4nO3EnHF4wb2gLR0SMfpkCDn0
	LiT+p/z6WNRi5ruCecGczddDDOjFa7HZhOF6+pFr4nSTG2OrFKKpPOTO4q+u7/fLhpN+v4cONf9
	0vsfEEnfj07xzZvD1H5xWxR44tcgUuEQPr7Q8OW/bY7dE/FUmXfrrzShXLHf5SjgSQYR+zFE9/m
	0FofO+HHdbjdvR/xL+hYYbndCNwcnbhMAPeZO5ifDDUukdA/4vsNQYKP4C91t33K3Xjl6TxIEBV
	embzHkr7PEi7tK2bioLNznpFYHlnu8phMgw=
X-Received: by 2002:a05:6402:2812:b0:6ba:9d0c:cc6a with SMTP id 4fb4d7f45d1cf-6ba9d0cce2amr14872645a12.30.1795909241010;
        Sat, 28 Nov 2026 15:40:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:39 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	tamizh.raja@oss.qualcomm.com,
	jtornosm@redhat.com,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	sriram.ramachandran@oss.qualcomm.com,
	yaojiale02@163.com,
	quic_pradeepc@quicinc.com,
	quic_msinada@quicinc.com,
	quic_vnaralas@quicinc.com,
	slakkavalli@datto.com,
	kvalo@kernel.org,
	sven@narfation.org,
	john@phrozen.org,
	toke@toke.dk,
	Christopher Griffin <christophergriffin05@gmail.com>
Subject: [PATCH ath-next v7 02/10] wifi: ath11k: report a dropped frame with its station
Date: Sun, 29 Nov 2026 00:40:31 +0100
Message-ID: <20261128234039.2255455-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128234039.2255455-1-julius@bairaktaris.de>
References: <20261128234039.2255455-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_154043_432760_2C8B7136 
X-CRM114-Status: GOOD (  24.80  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mac80211 charges a frame's airtime to its station when
ieee80211_tx_dequeue() hands the frame over. It returns the charge on tx
status to the station the driver passes, and in ieee80211_free_txskb()
to the station it finds from the 802.11 header. An encap offloaded
frame starts with its 802.3 header, so each ath11k path that frees one
leaves the charge with its station: the HTT REINJ and INSPECT statuses,
the frames in flight at firmware recovery, a completion whose peer is
not found or that carries no peer id, a completion for a radio that is
no longer active, and a frame ath11k_dp_tx() refuses. Once a station's
leaked charge in an access category reaches its high limit,
ieee80211_txq_airtime_check() stops that queue until the station
reassociates.

Keep the address of the frame's station in the skb control block, and
hand such an encap frame back with ieee80211_tx_status_ext() with its
station and without status info, so mac80211 returns the charge without
updating station statistics, then free it as dropped, as
ieee80211_free_txskb() does. A frame ath11k_dp_tx() refuses goes back
with the station mac80211 passed. Other dropped frames find their
station by its address with ieee80211_find_sta(), which does not depend
on the firmware peer table; the reset recovery frees the peers before
the frames in flight are returned. A socket that asked for an encap
frame's status now gets one, with the ack state ath11k set, where it got
none. An 802.11 frame is still freed with ieee80211_free_txskb().

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Link: https://lore.kernel.org/all/8d674f7c-68db-474f-8cb1-5645542db0ac@nbd.name/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: new; replaces the mac80211 patch
https://lore.kernel.org/all/20261122150541.3117507-1-julius@bairaktaris.de/
which Felix Fietkau asked to be solved in the driver:
https://lore.kernel.org/all/8d674f7c-68db-474f-8cb1-5645542db0ac@nbd.name/

 drivers/net/wireless/ath/ath11k/core.h  |  2 +
 drivers/net/wireless/ath/ath11k/dp_tx.c | 93 +++++++++++++++++++++++--
 drivers/net/wireless/ath/ath11k/dp_tx.h |  2 +
 drivers/net/wireless/ath/ath11k/mac.c   |  7 +-
 4 files changed, 96 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..7fa93df81a41d 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -113,6 +113,7 @@ static inline enum wme_ac ath11k_tid_to_ac(u32 tid)
 enum ath11k_skb_flags {
 	ATH11K_SKB_HW_80211_ENCAP = BIT(0),
 	ATH11K_SKB_CIPHER_SET = BIT(1),
+	ATH11K_SKB_STA = BIT(2),
 };
 
 struct ath11k_skb_cb {
@@ -122,6 +123,7 @@ struct ath11k_skb_cb {
 	u32 cipher;
 	struct ath11k *ar;
 	struct ieee80211_vif *vif;
+	u8 sta_addr[ETH_ALEN];
 } __packed;
 
 struct ath11k_skb_rxcb {
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 0e3b4e836001f..25a91681a2192 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -284,6 +284,66 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	return ret;
 }
 
+/**
+ * ath11k_dp_tx_drop() - return a frame without status info
+ * @ar: radio the frame was queued on
+ * @sta: station mac80211 queued the frame to, or NULL
+ * @msdu: the frame, already unmapped
+ *
+ * For a frame that was not transmitted, a completion whose peer is not
+ * found, or one for a radio that is no longer active. mac80211 charged the
+ * frame's airtime to its station when it handed the frame over. It finds
+ * the station of a dropped 802.11 frame from the header; an encap offloaded
+ * frame starts with its 802.3 header, so it goes back with the station.
+ * Without status info, mac80211 updates no station statistics for it and
+ * reports the ack state in the frame's flags to a socket that asked for its
+ * status. The frame is freed as dropped.
+ */
+void ath11k_dp_tx_drop(struct ath11k *ar, struct ieee80211_sta *sta,
+		       struct sk_buff *msdu)
+{
+	LIST_HEAD(free_list);
+	struct ieee80211_tx_status status = {
+		.sta = sta,
+		.skb = msdu,
+		.free_list = &free_list,
+	};
+
+	if (!(IEEE80211_SKB_CB(msdu)->flags & IEEE80211_TX_CTL_HW_80211_ENCAP)) {
+		ieee80211_free_txskb(ar->hw, msdu);
+		return;
+	}
+
+	ieee80211_tx_status_ext(ar->hw, &status);
+	skb_list_del_init(msdu);
+	dev_kfree_skb_any(msdu);
+}
+
+/*
+ * Find the station mac80211 queued a frame to by the address
+ * ath11k_mac_tx() kept; a station removed since is not found. The caller
+ * has had BH disabled or held the RCU read lock since before the frame left
+ * the idr, so the vif is still valid or ath11k_mac_vif_unref() cleared it,
+ * and a station found stays valid until the frame is reported.
+ */
+static struct ieee80211_sta *ath11k_dp_tx_find_sta(struct ieee80211_vif *vif,
+						   u8 flags, const u8 *addr)
+{
+	if (!vif || !(flags & ATH11K_SKB_STA))
+		return NULL;
+
+	return ieee80211_find_sta(vif, addr);
+}
+
+static void ath11k_dp_tx_drop_queued(struct ath11k *ar, struct sk_buff *msdu)
+{
+	struct ath11k_skb_cb *skb_cb = ATH11K_SKB_CB(msdu);
+
+	ath11k_dp_tx_drop(ar, ath11k_dp_tx_find_sta(skb_cb->vif, skb_cb->flags,
+						    skb_cb->sta_addr),
+			  msdu);
+}
+
 static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
 				    int msdu_id,
 				    struct dp_tx_ring *tx_ring)
@@ -307,7 +367,7 @@ static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
 	dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len, DMA_TO_DEVICE);
 
 	ar = ab->pdevs[mac_id].ar;
-	ieee80211_free_txskb(ar->hw, msdu);
+	ath11k_dp_tx_drop_queued(ar, msdu);
 
 	if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 		wake_up(&ar->dp.tx_empty_waitq);
@@ -330,6 +390,8 @@ void ath11k_dp_tx_free_pending(struct ath11k_base *ab)
 
 	__skb_queue_head_init(&pending);
 
+	rcu_read_lock();
+
 	for (i = 0; i < ab->hw_params.hal_params->num_tx_rings; i++) {
 		tx_ring = &ab->dp.tx_ring[i];
 
@@ -345,8 +407,10 @@ void ath11k_dp_tx_free_pending(struct ath11k_base *ab)
 		skb_cb = ATH11K_SKB_CB(msdu);
 		dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len,
 				 DMA_TO_DEVICE);
-		ieee80211_free_txskb(skb_cb->ar->hw, msdu);
+		ath11k_dp_tx_drop_queued(skb_cb->ar, msdu);
 	}
+
+	rcu_read_unlock();
 }
 
 static void
@@ -360,6 +424,9 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 	struct ath11k_skb_cb *skb_cb;
 	struct ath11k *ar;
 	struct ath11k_peer *peer;
+	struct ieee80211_vif *vif;
+	u8 sta_addr[ETH_ALEN];
+	u8 flags;
 
 	spin_lock(&tx_ring->tx_idr_lock);
 	msdu = idr_remove(&tx_ring->txbuf_idr, ts->msdu_id);
@@ -375,13 +442,17 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 	info = IEEE80211_SKB_CB(msdu);
 
 	ar = skb_cb->ar;
+	/* info->status below overwrites skb_cb */
+	vif = skb_cb->vif;
+	flags = skb_cb->flags;
+	memcpy(sta_addr, skb_cb->sta_addr, ETH_ALEN);
 
 	if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 		wake_up(&ar->dp.tx_empty_waitq);
 
 	dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len, DMA_TO_DEVICE);
 
-	if (!skb_cb->vif) {
+	if (!vif) {
 		ieee80211_free_txskb(ar->hw, msdu);
 		return;
 	}
@@ -411,7 +482,8 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 			   "dp_tx: failed to find the peer with peer_id %d\n",
 			    ts->peer_id);
 		spin_unlock_bh(&ab->base_lock);
-		ieee80211_free_txskb(ar->hw, msdu);
+		ath11k_dp_tx_drop(ar, ath11k_dp_tx_find_sta(vif, flags, sta_addr),
+				  msdu);
 		return;
 	}
 	spin_unlock_bh(&ab->base_lock);
@@ -597,6 +669,9 @@ static void ath11k_dp_tx_complete_msdu(struct ath11k *ar,
 	struct ath11k_peer *peer;
 	struct ath11k_sta *arsta;
 	struct rate_info rate;
+	struct ieee80211_vif *vif;
+	u8 sta_addr[ETH_ALEN];
+	u8 flags;
 
 	if (WARN_ON_ONCE(ts->buf_rel_source != HAL_WBM_REL_SRC_MODULE_TQM)) {
 		/* Must not happen */
@@ -608,7 +683,7 @@ static void ath11k_dp_tx_complete_msdu(struct ath11k *ar,
 	dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len, DMA_TO_DEVICE);
 
 	if (unlikely(!rcu_access_pointer(ab->pdevs_active[ar->pdev_idx]))) {
-		ieee80211_free_txskb(ar->hw, msdu);
+		ath11k_dp_tx_drop_queued(ar, msdu);
 		return;
 	}
 
@@ -617,6 +692,11 @@ static void ath11k_dp_tx_complete_msdu(struct ath11k *ar,
 		return;
 	}
 
+	/* info->status below overwrites skb_cb */
+	vif = skb_cb->vif;
+	flags = skb_cb->flags;
+	memcpy(sta_addr, skb_cb->sta_addr, ETH_ALEN);
+
 	info = IEEE80211_SKB_CB(msdu);
 	memset(&info->status, 0, sizeof(info->status));
 
@@ -670,7 +750,8 @@ static void ath11k_dp_tx_complete_msdu(struct ath11k *ar,
 			   "dp_tx: failed to find the peer with peer_id %d\n",
 			    ts->peer_id);
 		spin_unlock_bh(&ab->base_lock);
-		ieee80211_free_txskb(ar->hw, msdu);
+		ath11k_dp_tx_drop(ar, ath11k_dp_tx_find_sta(vif, flags, sta_addr),
+				  msdu);
 		return;
 	}
 	arsta = ath11k_sta_to_arsta(peer->sta);
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 9a26de411e83a..977cb48de7c0a 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -23,6 +23,8 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		 struct ath11k_sta *arsta, struct sk_buff *skb);
 void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id);
 void ath11k_dp_tx_free_pending(struct ath11k_base *ab);
+void ath11k_dp_tx_drop(struct ath11k *ar, struct ieee80211_sta *sta,
+		       struct sk_buff *msdu);
 int ath11k_dp_tx_send_reo_cmd(struct ath11k_base *ab, struct dp_rx_tid *rx_tid,
 			      enum hal_reo_cmd_type type,
 			      struct ath11k_hal_reo_cmd *cmd,
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index d6e07b98b65aa..ec92c825f809c 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6555,13 +6555,16 @@ static void ath11k_mac_op_tx(struct ieee80211_hw *hw,
 		return;
 	}
 
-	if (control->sta)
+	if (control->sta) {
 		arsta = ath11k_sta_to_arsta(control->sta);
+		memcpy(skb_cb->sta_addr, control->sta->addr, ETH_ALEN);
+		skb_cb->flags |= ATH11K_SKB_STA;
+	}
 
 	ret = ath11k_dp_tx(ar, arvif, arsta, skb);
 	if (unlikely(ret)) {
 		ath11k_warn(ar->ab, "failed to transmit frame %d\n", ret);
-		ieee80211_free_txskb(ar->hw, skb);
+		ath11k_dp_tx_drop(ar, control->sta, skb);
 	}
 }
 
-- 
2.53.0


