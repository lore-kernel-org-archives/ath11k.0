Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D995D60A2631
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 13:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ek5iH6ej;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Xr94IQU3;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hO5cGe5u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VYtvi0JRomgOGOCqymsA/q/UP6GickazPw/1g9jN/zI=; b=Ek5iH6ejxnIKfH
	IFZp1F0DOv8gk/Hz3f0gCunfAf9svuikIsnHrMlsiCh6WwZ1IL8M605J7MCMrss7MXcO3cwMygKFJ
	il210xB9K3e1ZHhr4m8X9kaAFL/5NQsk3Cb3U5BrzyJkNgxWa7ODCqEMmZJHbngO+6Nlj2kQ2zwrE
	qIWjiJ/iMIAzhUhbLzdoMYiyBFe7TTfHvaba2A2vTYFyRFIC/lVg2uUVx3tgfqSioiCc47yeyAp4o
	7OL9CcoS2WZHwnT7Gh4riQuwqg7iXhxduCYalnOs9cEU0jA9fLN5TZhoQz+asUD5wWcc941UEKQdf
	JILdxGupoA7VxoHsA04w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMg-0000000DTRu-29V6;
	Wed, 23 Dec 2026 13:26:46 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMe-0000000DTON-3iRh
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:26:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=VYtvi0JRomgOGOCqymsA/q/UP6GickazPw/1g9jN/zI=; b=Xr94IQU3H7lqKkwilEEsc7QQja
	dfLRJ6Nm5owL2DZlgTV2C6yQl49BAkmKbveRj8bJvK2quFRR4RNja+OQXAipxbN8lIzBafeyVpO7B
	Yz4U1H6A3X4/jwv3mqBWR4l+zXLERZbCyHzS5d0Q6Q2CC34wM1xubmDnLtJaNtfJwJN9AQKuhNeMl
	NzGhZHIljKzDDQ7kJuMh3/wAEX1LX7nTERSH6el9pjnxPbNFeESy1rUg6nbOZVmSDDjiOhp7EtWuw
	FWVekROl9JKJxW0nJeOTJSYGea4ZthO2AkgtFcoImUPqZ0Gc9mudu+8eOkUS9MFlxGwXeaDrvlhsW
	c4dOPiyg==;
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMX-0000000CHfG-1ait
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:42 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c5235be7be9so235209966b.2
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032396; x=1798637196; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VYtvi0JRomgOGOCqymsA/q/UP6GickazPw/1g9jN/zI=;
        b=hO5cGe5u0KtMLiYY60tfVrFKoMAnHNakxC90/FWOlMuXRvnV8/YZWW8ug7oOcwKQJ+
         vtg4xABFdubZdFFLfoyQ8ZgZ6sJnPCnx5qv1Q2PqUsXdFhLhswOGRr4MtptKemwrsO35
         ivQKbavha3JlNMe9wcNbI8k43Zz4cp45epLWmWi/Hv0CzaFsNsO9rNFl7q3w2q3VFb/+
         zs2sYeMnluvbTNVpxenW18yO27zAw56jyzQot3UCVUjaD7VW4uBH31UFVRV59j7XPkns
         PBTjgtiH1imd44uxa2aVFrehOmpoX+q9EQwcxl+gYsRsvN/6WjKi4wXyz5TO1Qh9/Xx6
         MbxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032396; x=1798637196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VYtvi0JRomgOGOCqymsA/q/UP6GickazPw/1g9jN/zI=;
        b=sPFyMr+oUD8rB3gqKWFeueBH66QwjBHxzom1uHJpfUsFQIlT4Z7k1D/cXan0YKeXtm
         Jh9vnBBT9B/FpSNyLfZtYgIvu6dfaUq7DZ6ojIqOHGC5zAqdl66Wyf1MchP8XCTfJPaL
         fWHHeMqIIXNj2H+pgo7XayCEtSRm6vMXcfNPMge9jVqX6OIXrysqZWnF9aUU0Iv8Ztb/
         v62e5otGZRVLSv3rUEDjJQtDbOlHkTsgAtceQBGzfwj8UqHHJMj3Zpp5EMlkNe4yqyQ3
         DBcHrKxryNHLYaQ5ZkEszOj/36XNz1VoQuR5Ow9+mUsiLwJ3UBy6ONMaRRGAOJX1EER3
         jcOA==
X-Forwarded-Encrypted: i=1; AL+hErFYU03OgAn0IdjglNDnwR+CahW2VHP/dbY1/64KEUBXdcmsRolfsr1oRLzn7UR/n5rDcsACt3M=@lists.infradead.org
X-Gm-Message-State: AB4q+uFnOp4XgJeD3vX06MoYNNffPhBkg6uPfLNLtftKws5P5D7Y10r7
	wvfKNCzH6Yf9FOhqrFklx49tbxT5otB3N7a/nEwTrBpthkNRze0hfutGhkZcvcKOLw==
X-Gm-Gg: AZFdTZeQbijStCs4qbwaQhVZBPOIwdYIu2JD9XiMnzSrkGbJqUvvPecCYtGOOVd+Iqi
	bNPdPmlo/+oAUGwQ1Wtc348Y+Hp9WyVvBV/npVyDwLHpn5TS/Gd5VLPzQuTeGtRIthC3+ydpeZ6
	QV8WNdqd0M3MUdLDilmHgmzK+WD7aTFI/LICnI6xvFE7Y/YwF2EzXRPY2NjuAZIgeXQvDMDtgpL
	8Q7oPE4W1Cru4BmPiuLGk30Miq1fGvpaqS902mN29A2vpm/a7/YTrca6t/amZvrWPQfavSI5jVm
	neuuC7Me066FfmvlvsXKa5cn4GPPKEFrVm7LouFSYC+Zu9aaNRA2BTbLAGQT/ORG6AdhPsd7fkU
	5cIWaXpMAf+l09fh69bTIUM98Tdnz7+RbadWYweduY4YVpDERMU5/JrmKXl37hDKPoC8Lbv33Qu
	Ss1TXO2KavpHW0AJ58SR7ofxkV43GTDrwzuO7OfdnlGXwm3r7X9iImBTLkL98ApUed5dD4yBlW8
	XJ/qttpvlv6PP5PnyXJ/C6bAMGJkBrcoiQl34DdNYBLqUyu2N4F09FByIHAbHqZfCgEzcjm2AOT
	T3IVus24jZjOFK2WsamNhaLFS4IR23dQbalygUDouK3KnwXAODAJdEeode4iiM2upz75e2WattF
	ZNmZ8hMy5mhimZEnHIdF+ish+WwdPXGivQVYRPI35KgQUqQA1lyHBZ4zaVBMvp8KruzAuJLE/q+
	SQVZvZ9D7y6GpYFQXHP8Dkgkc/5AfJb2rQFJ15kA/dTPkH+D6YouXnO4Bb0IvNQBm+hI2LfQqyz
	Hy0/TyTZFZzcM6haS/YcAZFYKyDhLf7t9po0mmX5gbJ66W+psdruD3ZSDe5L8FXxVgJW/2BIvQ+
	JffrRuxJwXg+C3sf9MMxkoa/6/a/79rUWg==
X-Received: by 2002:a17:907:b420:b0:c55:46b8:c9d1 with SMTP id a640c23a62f3a-c59ea802039mr372821466b.10.1798032395828;
        Wed, 23 Dec 2026 05:26:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:35 -0800 (PST)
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
Subject: [PATCH ath-next v2 01/14] wifi: ath11k: set up a TX frame before a completion can find it
Date: Wed, 23 Dec 2026 14:26:20 +0100
Message-ID: <6e0a020dca94a9db0077c6a127f5a14e302bf923.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_132639_623380_89CD9516 
X-CRM114-Status: GOOD (  16.27  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_dp_tx() puts a frame into the TX IDR first and encapsulates it,
maps it and fills its control block afterwards. Until then a completion
that names the new msdu_id finds a frame without a DMA address and a
radio in its control block, and frees it while ath11k_dp_tx() is still
working on it. No firmware is known to complete a frame that was not
queued to it.

When a TCL ring is full, the function also starts over for the next ring
and encapsulates the frame a second time: a protected frame in raw mode
grows by a second MIC, and a native Wi-Fi QoS frame, whose QoS control
field the first pass removed, is taken for a non-QoS frame and loses its
TID.

Set the frame up once, before it enters the IDR, and repeat only the
ring selection for the next ring.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Fixes: d687275b268b ("ath11k: Add dynamic tcl ring selection logic with retry mechanism")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 82 ++++++++++++-------------
 1 file changed, 40 insertions(+), 42 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cac970c92806a..057230da71f61 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -110,36 +110,6 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 
 	ring_selector = ab->hw_params.hw_ops->get_ring_selector(skb);
 
-tcl_ring_sel:
-	tcl_ring_retry = false;
-
-	ti.ring_id = ring_selector % num_tx_rings;
-	ti.rbm_id = ab->hw_params.hal_params->tcl2wbm_rbm_map[ti.ring_id].rbm_id;
-
-	ring_map |= BIT(ti.ring_id);
-
-	tx_ring = &dp->tx_ring[ti.ring_id];
-
-	spin_lock_bh(&tx_ring->tx_idr_lock);
-	ret = idr_alloc(&tx_ring->txbuf_idr, skb, 0,
-			DP_TX_IDR_SIZE - 1, GFP_ATOMIC);
-	spin_unlock_bh(&tx_ring->tx_idr_lock);
-
-	if (unlikely(ret < 0)) {
-		if (ring_map == (BIT(num_tx_rings) - 1) ||
-		    !ab->hw_params.tcl_ring_retry) {
-			atomic_inc(&ab->soc_stats.tx_err.misc_fail);
-			return -ENOSPC;
-		}
-
-		/* Check if the next ring is available */
-		ring_selector++;
-		goto tcl_ring_sel;
-	}
-
-	ti.desc_id = FIELD_PREP(DP_TX_DESC_ID_MAC_ID, ar->pdev_idx) |
-		     FIELD_PREP(DP_TX_DESC_ID_MSDU_ID, ret) |
-		     FIELD_PREP(DP_TX_DESC_ID_POOL_ID, pool_id);
 	ti.encap_type = ath11k_dp_tx_get_encap_type(arvif, skb);
 
 	if (ieee80211_has_a4(hdr->frame_control) &&
@@ -193,10 +163,8 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		ath11k_dp_tx_encap_nwifi(skb);
 		break;
 	case HAL_TCL_ENCAP_TYPE_RAW:
-		if (!test_bit(ATH11K_FLAG_RAW_MODE, &ab->dev_flags)) {
-			ret = -EINVAL;
-			goto fail_remove_idr;
-		}
+		if (!test_bit(ATH11K_FLAG_RAW_MODE, &ab->dev_flags))
+			return -EINVAL;
 		break;
 	case HAL_TCL_ENCAP_TYPE_ETHERNET:
 		/* no need to encap */
@@ -204,17 +172,15 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	case HAL_TCL_ENCAP_TYPE_802_3:
 	default:
 		/* TODO: Take care of other encap modes as well */
-		ret = -EINVAL;
 		atomic_inc(&ab->soc_stats.tx_err.misc_fail);
-		goto fail_remove_idr;
+		return -EINVAL;
 	}
 
 	ti.paddr = dma_map_single(ab->dev, skb->data, skb->len, DMA_TO_DEVICE);
 	if (unlikely(dma_mapping_error(ab->dev, ti.paddr))) {
 		atomic_inc(&ab->soc_stats.tx_err.misc_fail);
 		ath11k_warn(ab, "failed to DMA map data Tx buffer\n");
-		ret = -ENOMEM;
-		goto fail_remove_idr;
+		return -ENOMEM;
 	}
 
 	ti.data_len = skb->len;
@@ -222,6 +188,38 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	skb_cb->vif = arvif->vif;
 	skb_cb->ar = ar;
 
+tcl_ring_sel:
+	tcl_ring_retry = false;
+
+	ti.ring_id = ring_selector % num_tx_rings;
+	ti.rbm_id = ab->hw_params.hal_params->tcl2wbm_rbm_map[ti.ring_id].rbm_id;
+
+	ring_map |= BIT(ti.ring_id);
+
+	tx_ring = &dp->tx_ring[ti.ring_id];
+
+	spin_lock_bh(&tx_ring->tx_idr_lock);
+	ret = idr_alloc(&tx_ring->txbuf_idr, skb, 0,
+			DP_TX_IDR_SIZE - 1, GFP_ATOMIC);
+	spin_unlock_bh(&tx_ring->tx_idr_lock);
+
+	if (unlikely(ret < 0)) {
+		if (ring_map == (BIT(num_tx_rings) - 1) ||
+		    !ab->hw_params.tcl_ring_retry) {
+			atomic_inc(&ab->soc_stats.tx_err.misc_fail);
+			ret = -ENOSPC;
+			goto fail_unmap_dma;
+		}
+
+		/* Check if the next ring is available */
+		ring_selector++;
+		goto tcl_ring_sel;
+	}
+
+	ti.desc_id = FIELD_PREP(DP_TX_DESC_ID_MAC_ID, ar->pdev_idx) |
+		     FIELD_PREP(DP_TX_DESC_ID_MSDU_ID, ret) |
+		     FIELD_PREP(DP_TX_DESC_ID_POOL_ID, pool_id);
+
 	hal_ring_id = tx_ring->tcl_data_ring.ring_id;
 	tcl_ring = &ab->hal.srng_list[hal_ring_id];
 
@@ -250,7 +248,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 			ring_selector++;
 		}
 
-		goto fail_unmap_dma;
+		goto fail_remove_idr;
 	}
 
 	ath11k_hal_tx_cmd_desc_setup(ab, hal_tcl_desc +
@@ -269,9 +267,6 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 
 	return 0;
 
-fail_unmap_dma:
-	dma_unmap_single(ab->dev, ti.paddr, ti.data_len, DMA_TO_DEVICE);
-
 fail_remove_idr:
 	spin_lock_bh(&tx_ring->tx_idr_lock);
 	idr_remove(&tx_ring->txbuf_idr,
@@ -281,6 +276,9 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	if (tcl_ring_retry)
 		goto tcl_ring_sel;
 
+fail_unmap_dma:
+	dma_unmap_single(ab->dev, ti.paddr, ti.data_len, DMA_TO_DEVICE);
+
 	return ret;
 }
 
-- 
2.53.0


