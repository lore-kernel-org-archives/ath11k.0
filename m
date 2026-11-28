Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA2F560A380B
	for <ath11k@archiver.kernel.org>; Sat, 28 Nov 2026 23:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0VnW2Ap2;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QYCKOfBs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SJjOGPN0lNv5QXjpYmNCa5RdoiNVEERQYE+3CTIr9zI=; b=0VnW2Ap2+KPWOr
	BYfidp+Hf73/E4pFC5L2kDKH4S+aaXv1YsOQOynMX2jhsypiqNsUCxQb3mjECVIQWGKeyW6OVDgxG
	n5K6FnuHVu3p2id0maN34SYjlykZcgJwVlbvIQuicEZpXq1lc9moYjFy/ZznyQMzU13q/T77hs+xp
	jU5R9xjjFpoz1XjVCCY5vnViyT+SRMs8Dh9YqH4q6T/1yCz+9B+cF7/u3Sz3nEZh7dyTrVzNBax94
	ybaXGM4ur8VlEMpwe7R4/N1/qeNuaNowcHMKSFq2WRkRbb7yEc59Ak/pTY5etWqFLJBpFx9wUZQS5
	dsNp7y9Yj8Zev5egxh9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXS2G-00000001KHe-1bsP;
	Sat, 28 Nov 2026 23:40:52 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXS2D-00000001KBm-0h7k
	for ath11k@lists.infradead.org;
	Sat, 28 Nov 2026 23:40:50 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c50933bdf4bso1736754366b.1
        for <ath11k@lists.infradead.org>; Sat, 28 Nov 2026 15:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909247; x=1796514047; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SJjOGPN0lNv5QXjpYmNCa5RdoiNVEERQYE+3CTIr9zI=;
        b=QYCKOfBsWRY/xD35FcRsItUNBEmkAvzhCwGCU2iydpk+Bsi3NOSMLSj+nIrg5jWaAU
         5DAUeXKU9AEpzwODidBPclvL+nxX+xQkpkd2lARpn0CPDBsq6TACV7aJ7plkHPP3PcCQ
         fLwsHQkoBaqS4K4uE1labDQ3nQFev4vUqRnFtfc7iuOe94Mm6yXVbUYAWwr7Hxv92Sl5
         r61Xa2Q+08P2gFolGYhLadvMO53c+NVs4uK6fQ2xP6yY7hvc1/YOuEv4BzxkFUYPfjPb
         1dMsUmV4Kv11v2r6jwn1mcT1dAIGzeth+RBozbYsEXOi7L2H5yDn03JQeMGunL+yqU7O
         IhwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909247; x=1796514047;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SJjOGPN0lNv5QXjpYmNCa5RdoiNVEERQYE+3CTIr9zI=;
        b=TE16e+waHRZOkL4y+x6k3Ti0N3ZbZMyVF0IElTtF30q9d1sgiuaQnIP5vf4R8g3d9Q
         0xvV/eLC+dViHEnNK/QrzZwO6G97UbblcUbG2wXy7zD3r/ZSPeCIu9GLHRAWwaHtMFFf
         LcY/Q0fBOQcNjTnEnfZAB5ut7trLG3Jr3RhlCXAucoCjL/u4WVZmAjNHrUedhoDmLg8a
         abOTtHFA9hlqNspvE3+UTTeQ98ppqNFmc0UFVLch3ULK7d1Z+By9xKUdNTXVXBUQlvCi
         sDFRBJ2915deN/HfxNK6UBcnluUgZJSX5wMeRvn8HujVLvHpvK/OP5xIEZ8vgRfjSqpB
         A2Ag==
X-Forwarded-Encrypted: i=1; AL+hErHogZ5EPNPiked79rC5dbWCp8NYInCKB6kO9Pm9BuV38twcaXUnjjAIA6SldNuYRGeeUDNQfH8=@lists.infradead.org
X-Gm-Message-State: APuU4Z/8cZs/LewmCsy7/HZgUTJQmnAZkSITA5Sm97hwBJzmsHl6iLiH
	mGK4HOnWFAV2vqzLpk9z3TqMOImvWx1t6VvAVFs6ePy2Q6gLO12sjbruejoQMZm/EznuFLyeqlf
	7j+Ljbd+J
X-Gm-Gg: AZFdTZcBo892+qm3HliIgMpbh1QboxbIgMrwLyQKDpnJJTR8xMeqxXSiDmcmM1fAgbr
	hGvomgtRTbx2605aslx1ezdts1DYHJ5UaOg5hjBJarfBFj9ONqIlxOOjDAuzoYlQIjP/CRHcYUV
	aG7wSxmKVGb+H1qBKE/dOtNL6nGZpDN0X+9c0qXmKfxcQRmHu+DEqugEgJBaOw4Jz5VNM26Jh9P
	lQ8fq1sIhw9Xlx5zHGFT7UoyMRhx2rYnJUlq85IB3f2LZxKuSmDXwrKDS8mzSXCdWxv58sQpYbG
	YnSo01XcxuA9sKUpfPw0qKollC8zs+awTZDlkkvPyRfcTnOko1gbJK5ATu4Yp6EPFxJLA0PVUvN
	jOLqJHG11P/q629zDTH10n0w5kybksrqaM+hP6vREzwbvOCa/adY66ij2/cPaN7kqGKpT7c7OHQ
	BWTZsywrV3CC4rN/MuZQZy5XmxtCOFEnbpIDZvP6S15JLngM27ywwWS0v8Miu/oc3VOAYHZkZDk
	+rnaIc1k+tGiMipM6WWxqJFCHuK1n0qB8pBBG7hkvvb7JBEvTxT5qwvYerbcoEACkFmzoz0BUVd
	Zs7uKo9nVrv3SG25V1VJkbN/uYykfILA9WynyypuoaokgScWKTvbp3+b8anUVgam32nYnuy2+yI
	QrfJZ1KtJCtGqgk4jVmmrycl7g7ojy/1CgB2lvjeVkYSTbykbBgEJ4Fzrpkhn4PvRYoG07Yvwe5
	qubbkufdd5qbhCTQGQLIAA8FsaDzIMxDGX5fjZABctO2zr1pkblIAvNMNwwz8vuTdzVZrTCLGiF
	1tWG/WX8V+i5/2unE3Pd5CtWPukvQrezU/0IFtnQFja6Uy72nqA4wSbaYL1p4EPX/NMe6VX6lhc
	4PrW4XhD9KiFcw==
X-Received: by 2002:a17:907:1c8f:b0:c50:9412:93f0 with SMTP id a640c23a62f3a-c51317e3208mr2392295266b.8.1795909247297;
        Sat, 28 Nov 2026 15:40:47 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:46 -0800 (PST)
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
Subject: [PATCH ath-next v7 06/10] wifi: ath11k: schedule TXQs from the driver
Date: Sun, 29 Nov 2026 00:40:35 +0100
Message-ID: <20261128234039.2255455-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128234039.2255455-1-julius@bairaktaris.de>
References: <20261128234039.2255455-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_154049_234267_DE3D8347 
X-CRM114-Status: GOOD (  17.06  )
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

The wake_tx_queue handler serves only the txq mac80211 passes it, so
there is no deficit round robin between stations. Run the round in the
driver: walk the access category's active txqs with
ieee80211_next_txq() and drain each through the TCL ring check until the
airtime queue limit binds or the queue empties. A full ring ends the
round, since all txqs of a round share it. Each round holds a
per-category lock, as in ath10k, because mac80211 forbids concurrent
rounds on one category and the next patch also starts rounds from tx
completion. The design was proposed for ath11k in [1].

Link: https://lore.kernel.org/all/20230501130725.7171-1-quic_tamizhr@quicinc.com/ [1]

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: no change

 drivers/net/wireless/ath/ath11k/core.h |  5 +++
 drivers/net/wireless/ath/ath11k/mac.c  | 44 +++++++++++++++++++++++---
 2 files changed, 44 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 7fa93df81a41d..9e81709b98099 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -711,6 +711,11 @@ struct ath11k {
 	 */
 	spinlock_t data_lock;
 
+	/* serialises one scheduling round per access category against the
+	 * other contexts that drive it
+	 */
+	spinlock_t txq_lock[IEEE80211_NUM_ACS];
+
 	struct list_head arvifs;
 	/* should never be NULL; needed for regular htt rx */
 	struct ieee80211_channel *rx_channel;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 244e2a5b27b1d..0744d02b8dc84 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10081,13 +10081,12 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 	return ret;
 }
 
-static void ath11k_mac_op_wake_tx_queue(struct ieee80211_hw *hw,
-					struct ieee80211_txq *txq)
+static int ath11k_mac_tx_push_txq(struct ath11k *ar, struct ieee80211_txq *txq)
 {
 	struct ieee80211_tx_control control = {
 		.sta = txq->sta,
 	};
-	struct ath11k *ar = hw->priv;
+	struct ieee80211_hw *hw = ar->hw;
 	struct dp_tx_ring *tx_ring;
 	struct hal_srng *tcl_ring;
 	struct sk_buff *skb;
@@ -10100,6 +10099,10 @@ static void ath11k_mac_op_wake_tx_queue(struct ieee80211_hw *hw,
 	tx_ring = &ar->ab->dp.tx_ring[ring_id];
 	tcl_ring = &ar->ab->hal.srng_list[tx_ring->tcl_data_ring.ring_id];
 
+	/* ieee80211_tx_dequeue() applies the airtime queue limit, so a
+	 * selection ends where that limit binds or the queue empties. A full
+	 * TCL ring ends the whole round.
+	 */
 	while (1) {
 		if (unlikely(test_bit(ATH11K_FLAG_CRASH_FLUSH,
 				      &ar->ab->dev_flags)))
@@ -10113,7 +10116,7 @@ static void ath11k_mac_op_wake_tx_queue(struct ieee80211_hw *hw,
 
 		if (num_free == 0) {
 			spin_unlock_bh(&tx_ring->wake_tx_lock);
-			break;
+			return -ENOSPC;
 		}
 
 		skb = ieee80211_tx_dequeue(hw, txq);
@@ -10126,6 +10129,34 @@ static void ath11k_mac_op_wake_tx_queue(struct ieee80211_hw *hw,
 
 		spin_unlock_bh(&tx_ring->wake_tx_lock);
 	}
+
+	return 0;
+}
+
+static void ath11k_mac_schedule_txq(struct ath11k *ar, u8 ac)
+{
+	struct ieee80211_hw *hw = ar->hw;
+	struct ieee80211_txq *txq;
+
+	spin_lock_bh(&ar->txq_lock[ac]);
+
+	ieee80211_txq_schedule_start(hw, ac);
+	while ((txq = ieee80211_next_txq(hw, ac))) {
+		int ret = ath11k_mac_tx_push_txq(ar, txq);
+
+		ieee80211_return_txq(hw, txq, false);
+		if (unlikely(ret))
+			break;
+	}
+	ieee80211_txq_schedule_end(hw, ac);
+
+	spin_unlock_bh(&ar->txq_lock[ac]);
+}
+
+static void ath11k_mac_op_wake_tx_queue(struct ieee80211_hw *hw,
+					struct ieee80211_txq *txq)
+{
+	ath11k_mac_schedule_txq(hw->priv, txq->ac);
 }
 
 static const struct ieee80211_ops ath11k_ops = {
@@ -10820,7 +10851,7 @@ int ath11k_mac_allocate(struct ath11k_base *ab)
 	struct ath11k *ar;
 	struct ath11k_pdev *pdev;
 	int ret;
-	int i;
+	int i, j;
 
 	if (test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))
 		return 0;
@@ -10854,6 +10885,9 @@ int ath11k_mac_allocate(struct ath11k_base *ab)
 
 		pdev->ar = ar;
 		spin_lock_init(&ar->data_lock);
+
+		for (j = 0; j < IEEE80211_NUM_ACS; j++)
+			spin_lock_init(&ar->txq_lock[j]);
 		INIT_LIST_HEAD(&ar->arvifs);
 		INIT_LIST_HEAD(&ar->ppdu_stats_info);
 		mutex_init(&ar->conf_mutex);
-- 
2.53.0


