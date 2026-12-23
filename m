Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC26B606A6B2
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 13:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kf1QOVkb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=fsGx8bLO;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=atMP2qWL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Svefk009SGY8fPOh63Yvj67MNcms3i55uPu5kWlFvB0=; b=kf1QOVkbfK+N4K
	4Q3hUnJuTgtvv9YaafXtdTJ9QioHpi5nj1AWqZzDnpVF37vJyaca4MlMkPtLsNpDaYG3/KuArJfKC
	V5Ar+SkVqrVC/xVGOVi/vYsjMqcgCaNCwsyla+n2ntIadeqHkMzAu0dPm0pbzriTB0+W/edHO2pNe
	iK4qZd9i9Alp5HoAM+XymmiRXCirNywUVpuqIc+dvNlZYE+9mpBZEiwzBtrPsFG2N6cFe48vrC2kr
	LVW0PV7KK0JbXDq5U3k5YiHbU2Iy8gNBT6BhqHZ8L5ChSvX4/kAvVeijI/DZaa1/PJP5gKYCdxVuL
	/utvJ5Liwg/csHS0cnKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMj-0000000DTVj-1EHS;
	Wed, 23 Dec 2026 13:26:49 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMf-0000000DTOj-1Fk7
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:26:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=Svefk009SGY8fPOh63Yvj67MNcms3i55uPu5kWlFvB0=; b=fsGx8bLOyK5XvLsZ39FEKpAooc
	9HVYjr8nEyBKjxwjo0yALZrN6TD8uzLOXkea7nYUAAlFSZyMQbRzJen80L1zhqOvdWBMjs975P2FL
	fs5IoVML36LkiTbOPmKK/Rze7xDRrleuepfqFravNjXlZGsyf1wMeTug4TAmnWAUbGX82uTDPxjpp
	gtESrjLmbuGqcWUYViRMSlCrXhihNkvTMrBQw7Izwl0H29FakykVe/I1s/ncSEz2141z2Cz1YdieM
	1KAVtykjsSijLi3S5EQ+k5Xu0CNl7q+VG1g7aJF1QugEjyWqVpkDrQwOVxDW0BNChyzVbbaFkaA8l
	aTOloB+w==;
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMZ-0000000CHfO-2J2S
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:43 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c59a3761303so299527266b.3
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032398; x=1798637198; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Svefk009SGY8fPOh63Yvj67MNcms3i55uPu5kWlFvB0=;
        b=atMP2qWLeCOLUVSM0iArn0/okXtL41BrFh1prgMOhNPvScUwI0r8YgtA6xUx6kHpYz
         31eQN6zuhLMZrlqk/6J5NWlXpwoEOHElYH39wKst5gKfVfRaKKzs88lCB/ncqKrcuZPm
         TH6Mgte1VjB1py4MYQSCrdUx2GphneXT/NWwDENI3LbNVTpvGWXZnrvtrIDmFBMtkl15
         P5bSEuZawUKhthmcp30Nm5nl0mKNKDULm9v55haFjWQqgl8QiZm5/TP3mQGWnwpOy4er
         EHqi7VAHrIgtyh2h8AfwhP5c/5BE/RkUJXvRJF8mFmpsU2fBY6R6V8g2VAO3wqQNUYPZ
         Mzaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032398; x=1798637198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Svefk009SGY8fPOh63Yvj67MNcms3i55uPu5kWlFvB0=;
        b=rK2WTN564AOUVljyUlklMy+bvdgM2RN7vs//U3QxLWjbt1klc29nYpNs8kPMnHbUEo
         2ysv7vVYOFEZ1FhYLoJ35KM50WhcKDBk2tjQRltg9RpXpecdbky/rnIYc0YmZRMw532K
         NGdUCT0iFzYonrT3lsRYGUoo5DjHbVf2VVaVuu3v6pnpWT8jnjyBuAvy3vB266KEcZ38
         i+5tCf3jTLOGQVIjoJIXwBc6W/YiDwPoWWwC8OHJrE5NEiFJa+RzvVQ5aRgZMwK5dloB
         Jmx49ZIGYuChRwzu44X5W+MEHzEmsNrmD0xWJMC+mdNDWWarX/LZauhhfQ5xgmCotcgF
         jHhw==
X-Forwarded-Encrypted: i=1; AL+hErFzpN6YEllP09MBSfe5KcH3Q6GchvTqayWegi/URzeNfhHkJFC4ICJzl/1ZJmEAB/K/SpKgaog=@lists.infradead.org
X-Gm-Message-State: AB4q+uFhw1nE8PzTCVCBJL1qnIwM9eL+rKbdFByd9RXniFtSRtRVxXwe
	fl+Rzo1WukXAlYcAfPSF9ugiQT9P9xNWBCBPOLX26zubaTJKtgcJJbfYLQyiMkaCi/9aiRIJmV4
	drWHsM+Bm
X-Gm-Gg: AZFdTZcI+JcU1EDHb/sWudklFCRcpT7X//dav0HVAC+8Cbh7JN99/xynI5t4EwJXcnT
	zIrpSP/PUCjjpABIxEvtSq5Csz4Ljk5UDeMhC5skJCWSBOCuR8b/ykfjK1KkPoTukFdvFLI5I8F
	bhlD9cSNVyvF28pLPGw/eKAuw/tPS4JeBkdk1sD1B8PwuFQBSaoQPn92DqgdEJ/rsVTWFdPBXtN
	VL3C69Jzoby1usMe9uC0AXbaTQBf3K9kFMf3ILaSFnSpEQaE+24Ji3BhEzM29yCzLGjmTmdoqwg
	3avDAwJuOScV5MRcNvDeTpm8lap3/rf2Iugc2GySUobVsMs73Z9wdG0zMBOItr4wSlcOfxYzQnb
	jiCIPwFc6QgssGfrVpDSgasrLS1/mzBAjhq7FHXHbkUugUQkKqlvJ/qmnj59CfRWh9ORLf1emRr
	Upg36pjuuQ+QIxotPhYXKLzJmmW8Fyq55HeItQVhFCXZ8ldGvg4YAGI3499d89Kru4StWd6xTiK
	+oMf25rhXEAJFgH3PUqfbkXd/Y0PKwzAt1ftO9fe88N5+iJj9+z/wQmzWNhlDhyhdSwTV8ez1Ou
	jWNBAlXVVOeDIv4sHFFQD5DKjkzX+zzhbdZ179TPe1roqw0daxXRQVukA/Q3WqyB0fiGi70Rd5j
	MNqimsPdmTYXYn7Qz14p4ME67N3i9ejgfOdcVZKc45q6r7KzzHWzOhXoxOfC5uwiIktLMHTweUx
	g/zXIqPKS1XZMaij1hV9VhZSKqcBhYm32EbClSe98uyjE3DD3tpv7+yZFA3xjXdImESXlKl3Q4R
	+rhDGnfk7xLC8/QIxeLVLTHnwfBfs1lCnBSZ5/BboO5EOPAQ0xeUMqobJwuHai0/pfM1MLsVbKc
	nK99az0LENvzSnXQuj50mJgRpaKBOsnFxA==
X-Received: by 2002:a17:907:9605:b0:c52:701c:eab3 with SMTP id a640c23a62f3a-c59ea82da53mr374500666b.43.1798032397724;
        Wed, 23 Dec 2026 05:26:37 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:36 -0800 (PST)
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
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 02/14] wifi: ath11k: take the radio of a TX completion from the frame
Date: Wed, 23 Dec 2026 14:26:21 +0100
Message-ID: <0297be9a65baed002f2b58220e9a5501267af7da.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_132641_499149_5158F523 
X-CRM114-Status: GOOD (  14.13  )
X-Spam-Score: -0.2 (/)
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The software cookie of a TX descriptor carries the pdev index of its
radio in DP_TX_DESC_ID_MAC_ID, a 2-bit field.
ath11k_dp_tx_completion_handler() reads it back from the WBM release
entry the device writes and uses it unchecked as an index into
ab->pdevs[], which has MAX_RADIOS (3) entries: for a release by the TQM
directly, and for a release by the firmware through
ath11k_dp_tx_free_txbuf(). A MAC id of 3 reads past ab->pdevs[] and
takes what follows as the radio; a MAC id for which no radio exists
gives a NULL radio. Either is dereferenced.

The frame names its radio itself: ath11k_dp_tx() stores it in the
frame's control block before it queues the frame, and
ath11k_dp_tx_htt_tx_complete_buf() already takes it from there. Take it
from there on the other two paths too, and stop reading the MAC id on
the completion path.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 057230da71f61..5d21d57015916 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -282,8 +282,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	return ret;
 }
 
-static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
-				    int msdu_id,
+static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, int msdu_id,
 				    struct dp_tx_ring *tx_ring)
 {
 	struct ath11k *ar;
@@ -301,11 +300,11 @@ static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
 	}
 
 	skb_cb = ATH11K_SKB_CB(msdu);
+	ar = skb_cb->ar;
 
 	dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len, DMA_TO_DEVICE);
 	dev_kfree_skb_any(msdu);
 
-	ar = ab->pdevs[mac_id].ar;
 	if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 		wake_up(&ar->dp.tx_empty_waitq);
 }
@@ -386,8 +385,8 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 
 static void
 ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
-				     void *desc, u8 mac_id,
-				     u32 msdu_id, struct dp_tx_ring *tx_ring)
+				     void *desc, u32 msdu_id,
+				     struct dp_tx_ring *tx_ring)
 {
 	struct htt_tx_wbm_completion *status_desc;
 	struct ath11k_dp_htt_wbm_tx_status ts = {};
@@ -417,7 +416,7 @@ ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_REINJ:
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_INSPECT:
-		ath11k_dp_tx_free_txbuf(ab, mac_id, msdu_id, tx_ring);
+		ath11k_dp_tx_free_txbuf(ab, msdu_id, tx_ring);
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_MEC_NOTIFY:
 		/* This event is to be handled only when the driver decides to
@@ -693,7 +692,6 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 	struct dp_tx_ring *tx_ring = &dp->tx_ring[ring_id];
 	u32 *desc;
 	u32 msdu_id;
-	u8 mac_id;
 
 	spin_lock_bh(&status_ring->lock);
 
@@ -730,14 +728,12 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 
 		desc_id = FIELD_GET(BUFFER_ADDR_INFO1_SW_COOKIE,
 				    tx_status->buf_addr_info.info1);
-		mac_id = FIELD_GET(DP_TX_DESC_ID_MAC_ID, desc_id);
 		msdu_id = FIELD_GET(DP_TX_DESC_ID_MSDU_ID, desc_id);
 
 		if (unlikely(ts.buf_rel_source == HAL_WBM_REL_SRC_MODULE_FW)) {
 			ath11k_dp_tx_process_htt_tx_complete(ab,
 							     (void *)tx_status,
-							     mac_id, msdu_id,
-							     tx_ring);
+							     msdu_id, tx_ring);
 			continue;
 		}
 
@@ -752,7 +748,7 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 
 		spin_unlock(&tx_ring->tx_idr_lock);
 
-		ar = ab->pdevs[mac_id].ar;
+		ar = ATH11K_SKB_CB(msdu)->ar;
 
 		if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 			wake_up(&ar->dp.tx_empty_waitq);
-- 
2.53.0


