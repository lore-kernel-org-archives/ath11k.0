Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB97606A687
	for <ath11k@archiver.kernel.org>; Fri, 18 Dec 2026 11:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MljA7b4p;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aq27QFkV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=K0b/Hp+267lZUqwY0btpuZVBIz71pA7go4ZgIDwM7kw=; b=MljA7b4pHefwMW
	t2WhqVkreQHJUpg2eziL/IlkWgLnhhM2f7bzm4aF5iVMxyYFmCBgs74F5f2Lf5qK4Gtfg4ykz94ZV
	k6OwMRD59VRfoKFzLtsrq8e8MEXpDHvSwK8vNsrhfWolp9i+GQa2igDABN836H/pdQDcF9xMMBzqz
	AzKKOn4s0W1NYfFsh/ngsVws2nyHOH9UVyJHBW0hchkm6KXzSE5TOqseKyyY/TTaatV1bsXGixPwQ
	Ld7XCR6LAI8A00JfKD3y60XyYjNkOjIed7+sQ+LMfYmm/abX6EuEccoTVElTKmFjoKWeyw4qrWXbH
	pxOLRZHQbG9pzNrXlOXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWW9-00000002Gkd-1nqB;
	Fri, 18 Dec 2026 11:52:57 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWW6-00000002GhA-2tMc
	for ath11k@lists.infradead.org;
	Fri, 18 Dec 2026 11:52:56 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c530a7692bcso269005066b.2
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 03:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594773; x=1798199573; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K0b/Hp+267lZUqwY0btpuZVBIz71pA7go4ZgIDwM7kw=;
        b=aq27QFkVshFkARaMVBf68DwIaQwp+QOrg42rgz3cJewWXYO4GEEnCM6riuiIcZzktt
         lU3kL6AMZUq3fOKO8oWn6EwQC3DPD7JudEJdS/nqiMq5uc6AX6TErde6awbDvsqUlidm
         P6MIaAQhb+hVfIWs0x3a47R7Xh53PTyrtED0nnFBh+rhKSjnDn9bkWyKKweTjVx03YT3
         2z9W0X79wgLoM/zHqpJM3E2Pw1dCvwfAzOb7law6j9N5w4wUs1/5wO/uMkCK9KD9yz5F
         EHfaOLIbCPXRcLTlEzAUq5Z6gO8Gi6xXeeRDdZ/+m8dkSXGIb2v//8/B61wfmbcU+4/b
         x2xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594773; x=1798199573;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K0b/Hp+267lZUqwY0btpuZVBIz71pA7go4ZgIDwM7kw=;
        b=N4ESCb7qY7wsKS55g+YJXdFQQS0Y5CKo6qwJz7QvC7D5ajGaLg3TBJqb0E99+ofV+F
         Zm6N8gvzGdi+C++hZLA1y2LKjilh9LJpptwPEfK6YPQ8CM+xMFvtrN1cIz7N1F4tLmul
         LkbGgFrbPvHvhfDxS9Re6AxmRYUNaKNzOLw9k8fYSWDdmfam8wpWfIA5whV2Gq0ZIJIu
         evrSel72jHlEQP/sIe2dCsVYlWoeSOuaSVguB9Fyb7yxQOmwC/IDC8vgFLDuUyuCB4Qz
         2uA/at1AfHdPC3QyD7VM3Cdir+Lzyjgnqjgt6xzMjGiWqxx8qIojnpda662YDTW7rd0o
         2cyQ==
X-Forwarded-Encrypted: i=1; AL+hErEmdSlx4dqjgV0ybcFmCtGhrTw5QpKQEpC2+NH7PiMENELSAFqYrYk+U0BciXqZcqbpCnufo8M=@lists.infradead.org
X-Gm-Message-State: AB4q+uFlFWXWlzw0vVj4lFk3otP5dagtOtg+xRdbzwKk8czoR8xwF4JD
	AULDAyss1rdR8ocvUrY50BcIb6KJJd+eeqw/jfm5L5YoC6cmZ21b5TeXSNgyP/zYdw==
X-Gm-Gg: AZFdTZcf+1vcjHYuhGlVam/R6OIsl6pC/3tfqfLe8IAv/1F3T1kse38CQQONyr6ApIh
	wZM1nOkTvj1V/y714LLS10zUPDZ/oZXWafjOLPKnZksDWqhxjAZtIPrzbtyAgByDVJz7bdD3kv8
	t5vYgSYWbYsKOJ9KLJj9jKPzn7VIqO/2/XJ8bn2NbtOm/i4aDy/+8jxYVGnPsXgcYVSIcQUwXY9
	P3VwJE+C5w9yuyBH/j/iHgzkOJw0A7FFg28q0XrfIwbtaR4BgZf1YGLNFCMbLZnjxNzeXYlNI3/
	5N87eF2oXJqJle/pvEQqoNNv0ZVXFvTljzp2ZAYeLZiuX8o0rl1v+M5y/KhbxQymUhvb1a8KRtR
	9jEwf7bPWDqG6FBTKx8GXagAVPnLsHo+rIuKEM89M7BF5E/R4V+RfniN6oky05vI1WvVZ7ZUQbU
	eW6N/0gc2eBOAyf/vDpQkiTaAahLhTcufivQPtfys1Rh9Tfcczca2I03NHd5hQ1jlkObDJ0nmH+
	izCJmC28hHOPSSMezlxDT9xaxPWjvMPfuVz9u9EBeJQsDc1CvMNmB0Y8BLz49+dTpks/+ISqaJL
	BBvxOFZ+7Px0z+uE4c2njPy4nVhAIwux54avl4/VpuQ4OUGapg38AKoiuLEZBSQAEwFx5SnJ39J
	AgdQpIA+jkufZ9rVn94ExbTcdi2fOnepgslesKlurrDFM6OGjVVgoyzwb5UeIf1cV2pg9g4z47a
	ffV1TnkpceSAZWSMZjY7dnoMXGhFqMAnVCOnn93cez5NQXaWdGQIIbCNLRd78qONUEfNbl9C5D1
	u2UAEsz88bH1MS86i3U+p6KX1W2JEGQJ8cM105K9iFiDfxSIIPj9jhWApdBv1HKe7IPpQKSdstN
	qdJxGBBTQ5IjFs9P+BZ+mbXj0QNgs7R5m5ATSIt/pKxr+N0mi+5icKmu
X-Received: by 2002:a17:907:60d0:b0:c55:678c:5cf0 with SMTP id a640c23a62f3a-c56a36dec65mr345147766b.13.1797594772638;
        Fri, 18 Dec 2026 03:52:52 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:52 -0800 (PST)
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
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next 1/8] wifi: ath11k: take the radio of a TX completion from the frame
Date: Fri, 18 Dec 2026 12:52:44 +0100
Message-ID: <20261218115251.1475297-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_035254_769844_3A8B1265 
X-CRM114-Status: GOOD (  13.06  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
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
index cac970c92806a..5b357a7f1d1f5 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -284,8 +284,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	return ret;
 }
 
-static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
-				    int msdu_id,
+static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, int msdu_id,
 				    struct dp_tx_ring *tx_ring)
 {
 	struct ath11k *ar;
@@ -303,11 +302,11 @@ static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
 	}
 
 	skb_cb = ATH11K_SKB_CB(msdu);
+	ar = skb_cb->ar;
 
 	dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len, DMA_TO_DEVICE);
 	dev_kfree_skb_any(msdu);
 
-	ar = ab->pdevs[mac_id].ar;
 	if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 		wake_up(&ar->dp.tx_empty_waitq);
 }
@@ -388,8 +387,8 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 
 static void
 ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
-				     void *desc, u8 mac_id,
-				     u32 msdu_id, struct dp_tx_ring *tx_ring)
+				     void *desc, u32 msdu_id,
+				     struct dp_tx_ring *tx_ring)
 {
 	struct htt_tx_wbm_completion *status_desc;
 	struct ath11k_dp_htt_wbm_tx_status ts = {};
@@ -419,7 +418,7 @@ ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_REINJ:
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_INSPECT:
-		ath11k_dp_tx_free_txbuf(ab, mac_id, msdu_id, tx_ring);
+		ath11k_dp_tx_free_txbuf(ab, msdu_id, tx_ring);
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_MEC_NOTIFY:
 		/* This event is to be handled only when the driver decides to
@@ -695,7 +694,6 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 	struct dp_tx_ring *tx_ring = &dp->tx_ring[ring_id];
 	u32 *desc;
 	u32 msdu_id;
-	u8 mac_id;
 
 	spin_lock_bh(&status_ring->lock);
 
@@ -732,14 +730,12 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 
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
 
@@ -754,7 +750,7 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 
 		spin_unlock(&tx_ring->tx_idr_lock);
 
-		ar = ab->pdevs[mac_id].ar;
+		ar = ATH11K_SKB_CB(msdu)->ar;
 
 		if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 			wake_up(&ar->dp.tx_empty_waitq);
-- 
2.53.0


