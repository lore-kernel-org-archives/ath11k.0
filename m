Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BFC60A381E
	for <ath11k@archiver.kernel.org>; Sat, 28 Nov 2026 23:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kjb6jK4W;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AF8LD5Fq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/hrQw2p3Jwj2b1QFHUzeXlt3tHoR32NtdMWum2pR2PA=; b=Kjb6jK4WbhbOyb
	wTv4Sj7VdIWhRhe/4yeGBKI10xMxih5Q3PCmIongcXSR1c1qF/jlyo9zZAhGuaZ6lg5d1NXi/7eU1
	EzhPENqGDP0xD7P5XUYtAV/x+JLkPRIKRZIUvXObylG2OswXmpgHw2QjdPWVmbOt+szhEboTq6OgB
	6uO7HXqNq9jDOwV6ZMHX77LR7BGwDce7jWCNFUazq+uS2pSXXg5ifGMh5cAmrnLnorE3wBoCuCA0F
	oL2w0nzyT5FnXqYzcUyd6uy4cigAwhiIWJVa5lMNDppwNf5wODjnKtyv9XtjVK9WBm8kto21gYBNW
	wjRWfu/Nkud/D5O6a/Fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXS2I-00000001KLV-2XOr;
	Sat, 28 Nov 2026 23:40:54 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXS2F-00000001KE8-26lY
	for ath11k@lists.infradead.org;
	Sat, 28 Nov 2026 23:40:54 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c4d21051042so553363166b.0
        for <ath11k@lists.infradead.org>; Sat, 28 Nov 2026 15:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909249; x=1796514049; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/hrQw2p3Jwj2b1QFHUzeXlt3tHoR32NtdMWum2pR2PA=;
        b=AF8LD5Fq1ZoSyEWO2iIKL4C90GgLgrO1Gf7nlseAFl2EvOfrLCMORVXSGoDW9bBSCm
         K0EO/KsowLWeoQttHKzrNWSE7t9MNlihltM3G2dbpMZQIvCkVoe/Y+bUjRUe84wLkjTx
         bZ6KZIoPA+XfFJs9QU+6p0WrD7ge9rG8hmNW6EpxWh1wGndhH+33rRxpDGJ927wofOYS
         1px/HbNprGL15WLx+icxNMO7qsB/r8sJIwi5YihQmu6A7rsFB+NgYARCe5eHEbz0xom9
         ZZhBwU9cIfjSaa6UqaKyjf04mqkQh+WiF6ESvekVarD2UyD8vpyZvz1oaMN9lUT9iKop
         LhFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909249; x=1796514049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/hrQw2p3Jwj2b1QFHUzeXlt3tHoR32NtdMWum2pR2PA=;
        b=1/n+y2dD1/hs8D4BqknM76zFCUGfbJrCLK5a7StnPIJM6xLgXMwWusEHExXys2F2VE
         TOwJp/hcmkHiJ3rlhNiNylcThLhxsgxisS/FNMHXRD6s0RX9dOZqM/uFtG+4Xd9f7/n9
         oVhhGRnhNzC/SI5XLGNLh0iFscAVtyS9kmVzm7V32buhSBKBI4+CawE4dvwn9RBEZ+fP
         Mr2iYimCRQ12c1URn+gMl8cY2HEem+jV7PrFv7yVoLqRMpC8+9sQlF+xVrk9iHczUv/u
         U1M7dPTdoRfqk3LdyaDUjyM+ZzMmCJW+O1lSZskYWmWIdFCcTFoJw5Z8iSG0QxT1WhBC
         OZxw==
X-Forwarded-Encrypted: i=1; AL+hErHOGCdBMAMiumJuwnbY6jfwKgUFwTJJFOofsYebnZi6ux8OLcO4pEysMm1V5hkBoGAvBpt8sp4=@lists.infradead.org
X-Gm-Message-State: APuU4Z/oXE1yrewf9y1SYSQzzoQeHTbeDsF+I0iNT/1JxETDeMjG6U1o
	Onlppu7SlJLvAXSM2+q6YsW0D8RKSx7mwov4ICqTd18vRNaMZ87vCNkF9IXEkCA1jQ==
X-Gm-Gg: AZFdTZcETJT0iwSPq8/+4HR5f6pteSChwOV6XcRrN8oOZEohBcOA+5z+eYzBgf1TEFS
	d23V9IINL7KCZZm1UlgXsWY6p5SBjOraDYxHmyVhKkz1oqq2bC6iZDMdxlmVw/DQKiVpahlQ7+e
	ZeuFc0fU8r1dCBTPZJaPqPbEwsktMeEG/8/UWUT+FgbAW2Bx66rqHHw3pGsa80bhPFTLraiqSl0
	bidAGb4oVU7d2RMbPFXsDdzbsT+1qMBf8YZtNZN1Q3/FbxHnb51XfOhl186mwGaBa6Obc28d4Hi
	53jU3sYvJwBGedgYNxQwtyHrR23R33VdJVB4iZWqgvv44XtqSi0hT9YMqppPZMq9qx1XtmLMF4d
	8zQoTKvu509LtHsxUCx6KU1QCM/mPGaMsgNZ0gPgCiB9BVPCZtr12nof04khbGmZCnEmkHeZVMZ
	QcTcD795xTP0/PuLw3h+NdyHhaLTPHaLU0UXN+iZxA1E2U7J1ovEar7fBZrNpb0SBQd5n2z/TTC
	R2zOwGBlqFVvv0Tn9p0CuvDmbSTe//3bvByyXqGtDyGP+Im268Hh/wj5kK8gVxFpZsulY3uzZPv
	Ec7rM4k0JAWHfHLSVllZOxa6j3bLsvPBtnzXs/JL4GcfgTdAoUIRIIVs2dm5l92FkaaMOH4z04a
	z75U0503zg2jZlcSJkpurALbkHesB8H7vO/GXqk/Zw5T0l+Rit7TMnehCJYFyh3RI963DYzCcHj
	OPe9MHyXjJfn+n2Ot2D5EtaEJ/bJpqamwrmXDqDkkYVFO1E4Ns3AuNF+Gv5qKKLqX9p+M2pTxdf
	c/Z7OXyrvbJcnokWZ+y4bCecnb2bzw3ABKux6vIpPD5uSB/VXfvgO9cnv6JOVhyNftR8+Z39rZY
	Olk+oRHbhVOlUA==
X-Received: by 2002:a17:906:2ed1:b0:c46:8909:963b with SMTP id a640c23a62f3a-c513a5ec7f6mr1889470766b.9.1795909249589;
        Sat, 28 Nov 2026 15:40:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:48 -0800 (PST)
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
Subject: [PATCH ath-next v7 07/10] wifi: ath11k: run the TXQ scheduler on tx completion
Date: Sun, 29 Nov 2026 00:40:36 +0100
Message-ID: <20261128234039.2255455-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128234039.2255455-1-julius@bairaktaris.de>
References: <20261128234039.2255455-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_154051_583903_80F095C3 
X-CRM114-Status: GOOD (  15.25  )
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

A station at its airtime queue limit gets airtime back only when the
hardware completes its frames, but ath11k starts a round only from
wake_tx_queue, so the backlog waits for the next frame from the stack.
Start a round for each access category, taken from the frame's queue
mapping, that a reaped completion belonged to, whether the hardware or
the firmware released the frame.

TCP download from a wired host to one 1x1 VHT80 station, BE
aql_txq_limit 500/1000 us, 20 s, three interleaved runs per arm, sender
RTT:

                    Mbit/s              RTT mean ms   RTT max ms
  with this patch   94.5, 94.4, 94.6    68, 62, 67    126, 135, 121
  without           74.0, 78.5, 72.4    28, 27, 27     55,  40,  40

Without it the link idles between arrivals, which also lowers its RTT.
At the default limits both arms reach 88 to 95 Mbit/s.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: no change; rebased over patch 2

 drivers/net/wireless/ath/ath11k/dp_tx.c | 33 +++++++++++++++++++------
 drivers/net/wireless/ath/ath11k/mac.c   |  7 ++++++
 drivers/net/wireless/ath/ath11k/mac.h   |  1 +
 3 files changed, 34 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index d4c98a2459ff0..d4c6367f6d79e 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -346,7 +346,8 @@ static void ath11k_dp_tx_drop_queued(struct ath11k *ar, struct sk_buff *msdu)
 
 static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
 				    int msdu_id,
-				    struct dp_tx_ring *tx_ring)
+				    struct dp_tx_ring *tx_ring,
+				    unsigned long *push)
 {
 	struct ath11k *ar;
 	struct sk_buff *msdu;
@@ -367,6 +368,8 @@ static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
 	dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len, DMA_TO_DEVICE);
 
 	ar = ab->pdevs[mac_id].ar;
+	__set_bit(mac_id * IEEE80211_NUM_ACS + skb_get_queue_mapping(msdu),
+		  push);
 	ath11k_dp_tx_drop_queued(ar, msdu);
 
 	if (atomic_dec_and_test(&ar->dp.num_tx_pending))
@@ -416,7 +419,8 @@ void ath11k_dp_tx_free_pending(struct ath11k_base *ab)
 static void
 ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 				 struct dp_tx_ring *tx_ring,
-				 struct ath11k_dp_htt_wbm_tx_status *ts)
+				 struct ath11k_dp_htt_wbm_tx_status *ts,
+				 unsigned long *push)
 {
 	struct ieee80211_tx_status status = {};
 	struct sk_buff *msdu;
@@ -446,6 +450,8 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 	vif = skb_cb->vif;
 	flags = skb_cb->flags;
 	memcpy(sta_addr, skb_cb->sta_addr, ETH_ALEN);
+	__set_bit(ar->pdev_idx * IEEE80211_NUM_ACS +
+		  skb_get_queue_mapping(msdu), push);
 
 	if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 		wake_up(&ar->dp.tx_empty_waitq);
@@ -498,7 +504,8 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 static void
 ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
 				     void *desc, u8 mac_id,
-				     u32 msdu_id, struct dp_tx_ring *tx_ring)
+				     u32 msdu_id, struct dp_tx_ring *tx_ring,
+				     unsigned long *push)
 {
 	struct htt_tx_wbm_completion *status_desc;
 	struct ath11k_dp_htt_wbm_tx_status ts = {};
@@ -523,12 +530,12 @@ ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
 		else
 			ts.peer_id = HTT_INVALID_PEER_ID;
 
-		ath11k_dp_tx_htt_tx_complete_buf(ab, tx_ring, &ts);
+		ath11k_dp_tx_htt_tx_complete_buf(ab, tx_ring, &ts, push);
 
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_REINJ:
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_INSPECT:
-		ath11k_dp_tx_free_txbuf(ab, mac_id, msdu_id, tx_ring);
+		ath11k_dp_tx_free_txbuf(ab, mac_id, msdu_id, tx_ring, push);
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_MEC_NOTIFY:
 		/* This event is to be handled only when the driver decides to
@@ -817,9 +824,10 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 	struct sk_buff *msdu;
 	struct hal_tx_status ts = {};
 	struct dp_tx_ring *tx_ring = &dp->tx_ring[ring_id];
+	unsigned long push = 0;
 	u32 *desc;
 	u32 msdu_id;
-	u8 mac_id;
+	u8 mac_id, i;
 
 	spin_lock_bh(&status_ring->lock);
 
@@ -863,7 +871,7 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 			ath11k_dp_tx_process_htt_tx_complete(ab,
 							     (void *)tx_status,
 							     mac_id, msdu_id,
-							     tx_ring);
+							     tx_ring, &push);
 			continue;
 		}
 
@@ -879,12 +887,23 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 		spin_unlock(&tx_ring->tx_idr_lock);
 
 		ar = ab->pdevs[mac_id].ar;
+		__set_bit(mac_id * IEEE80211_NUM_ACS + skb_get_queue_mapping(msdu),
+			  &push);
 
 		if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 			wake_up(&ar->dp.tx_empty_waitq);
 
 		ath11k_dp_tx_complete_msdu(ar, msdu, &ts);
 	}
+
+	/* A completion returns the airtime the frame was charged, which is
+	 * what an airtime-limited station in that access category is waiting
+	 * on. The arrivals that would otherwise start a round are themselves
+	 * queued behind that limit.
+	 */
+	for_each_set_bit(i, &push, ab->num_radios * IEEE80211_NUM_ACS)
+		ath11k_mac_tx_push_pending(ab->pdevs[i / IEEE80211_NUM_ACS].ar,
+					   i % IEEE80211_NUM_ACS);
 }
 
 int ath11k_dp_tx_send_reo_cmd(struct ath11k_base *ab, struct dp_rx_tid *rx_tid,
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 0744d02b8dc84..5312f0d8faf34 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10159,6 +10159,13 @@ static void ath11k_mac_op_wake_tx_queue(struct ieee80211_hw *hw,
 	ath11k_mac_schedule_txq(hw->priv, txq->ac);
 }
 
+void ath11k_mac_tx_push_pending(struct ath11k *ar, u8 ac)
+{
+	rcu_read_lock();
+	ath11k_mac_schedule_txq(ar, ac);
+	rcu_read_unlock();
+}
+
 static const struct ieee80211_ops ath11k_ops = {
 	.tx				= ath11k_mac_op_tx,
 	.wake_tx_queue			= ath11k_mac_op_wake_tx_queue,
diff --git a/drivers/net/wireless/ath/ath11k/mac.h b/drivers/net/wireless/ath/ath11k/mac.h
index 127cb476b44b7..b78a357b5472e 100644
--- a/drivers/net/wireless/ath/ath11k/mac.h
+++ b/drivers/net/wireless/ath/ath11k/mac.h
@@ -161,6 +161,7 @@ struct ath11k *ath11k_mac_get_ar_by_vdev_id(struct ath11k_base *ab, u32 vdev_id)
 struct ath11k *ath11k_mac_get_ar_by_pdev_id(struct ath11k_base *ab, u32 pdev_id);
 
 void ath11k_mac_drain_tx(struct ath11k *ar);
+void ath11k_mac_tx_push_pending(struct ath11k *ar, u8 ac);
 void ath11k_mac_peer_cleanup_all(struct ath11k *ar);
 void ath11k_mac_tx_mgmt_pending_free(struct ath11k *ar);
 u8 ath11k_mac_bw_to_mac80211_bw(u8 bw);
-- 
2.53.0


