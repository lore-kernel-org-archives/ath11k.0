Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7B6606A32A
	for <ath11k@archiver.kernel.org>; Sat, 28 Nov 2026 23:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=47IR1kTg;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yYw1biPF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UAbMaEXNTLGpLVQVcTictztrAzXVKPGlqdCvyDozsJs=; b=47IR1kTgUKp8Q7
	vhii/kkmP1o1JNmdpzZGEIBimyAMmRNtVNYwli/9ec97NQuJfG5WCxvAw6o0wI12ILHWkautRfpY8
	TrxBkF/mtc/++gedwIPE/wgZMExReev73vo1oySwSoPy9tb0FKTDja0VJWd1okjb84XfQMR+wjsmx
	Q5qRVZm3lTa1JdsfM3IUQIkHzX0dkxvDwaUrfMVDFNfFdMRK6hD4Hd/Y88LEj22Al+NpN6xAyb9K1
	LwBnaQnbWi7qXSMvmh86G5OFHcNqAfeCCPBvMHYQQ5GXlUPF7n5F+T4tW29DCaBGrLsMMy1eNIohm
	6TmYqng1IrkBual2g/UA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXS27-00000001K8E-1QJn;
	Sat, 28 Nov 2026 23:40:43 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXS24-00000001K70-2e41
	for ath11k@lists.infradead.org;
	Sat, 28 Nov 2026 23:40:41 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so1480627866b.2
        for <ath11k@lists.infradead.org>; Sat, 28 Nov 2026 15:40:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909239; x=1796514039; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UAbMaEXNTLGpLVQVcTictztrAzXVKPGlqdCvyDozsJs=;
        b=yYw1biPFIY176QkK1WzU/sJxfS/t6Lou0HUV5MVX0WBFb4WKKkxav8pfPDrcKfWLua
         O88gtdReEdKCkzSL7qw7tXQTqcNWu4waO+1rm6RNCpVieI4Gz3aFvfuaaLocr1lUl1N1
         6CcIcjHDcnfbY8HtAuobjAUhEQYupgcliVxuCn3h9JIGYfWchrkqAW+Q18Tqc62bhf4+
         Vm5ihT1BUgu3SzjRpGG5VVwqcGGCKBuB6QlP9joHHmITFd2PPRl+KPomUNOlQrvce5eJ
         YM8ne8AKS9KR7e7UMZIMtnz+XljKpkrk9TtrFFNYawIRk+tuWhNOxluYgdM6I8UuexJj
         Q53A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909239; x=1796514039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UAbMaEXNTLGpLVQVcTictztrAzXVKPGlqdCvyDozsJs=;
        b=K8NvRpcazjob8l88FZ72V5WkcqUE2kTd4+4rBqLxVDEW288uuFCTEBA1fXkz/+fMgU
         jwugqHG3/xoyaLMq9x/X1euaXkUXZReVlDmbyZEEnPduzU0ov55ZlweJi8UZRYUWdHd1
         7wITJ+PHFEi+S4YuKxi+yA22XqtL/PMn7jtFka0zL5mbX8K4kEXe/fvUvsuLNgdWToGf
         C+7ZK3TTMrs86N5Jzu+4VuBZnsJnl+Nt1qNmo+qiR1AZnF/gWahgSU90K2Zf2LytaNDY
         gWX3gzt/l5VdefIeSJN7gTn5GcSchlPicmLUaaAQu8axamIxb7E3Z9CQRIz6zljCbQDJ
         lu7A==
X-Forwarded-Encrypted: i=1; AL+hErERHNF4+l0ah1W/y0sVF25TWOf5TC+c7CAords41JsboCjGW9zinxkP7/sQfrD9j7yArtufrak=@lists.infradead.org
X-Gm-Message-State: APuU4Z+YqPFuSOXt+hfGtJrOYK76JKVPXWXByc3lY0X9JaIuor68weRf
	ml3bF2p+KUsKbxsBYFXfnp8dN/ArxwYkAfatL2U0mHnv5Lg/qQWv46KFzRgCqwsmDg==
X-Gm-Gg: AZFdTZd8IHVolkG3HMLXBhGz7uwh0Ov/vguEPHkdVy+cAIlYekrduNWdt2AkxObzz6g
	mBrv/tW+7c0XAadNug1i3sW7OJ8w73X+MB9mDtDhzr+FY2umB5K/44Bx3CEoovOxCuayXh/copj
	e88ErhgsgYIU+nrWszrCe6Zadah8n0xyMRUgG1r2K4cT47DJBr2VRfHglkwjCzwLqoVcxZLMOB8
	jQpLk4soALm3ZKU1MS4Knhnigy8/sRMNKBLTmF5aDBkKtl6l8GpGlvRLOgw1QpIxlAn+C85JDZN
	qiMx/PbLv34MQs0Fi5vTsWhJue2sbPC27Bi84CRBaDwtiUtsl1DS8n8mlW3gWPcNW+GvOWnkDzA
	Py0xzrFujaBXHP8BzHgt9bh/1bR4v+gzvj+LqzoyL5yuT/BxDRhPfR8X892ib5uCarVCokJ0A8P
	a8SeT+FN0IgCWGRFFUxYjXEqtJEb5Ttm62d/Mid8ahR10wGwlst93p/vXyymhKGrPP24opRHleu
	84g9lGaFdRdTJy2eJZZ+dLZ2UofPK18YxKbmOZDmlJzXmt3Yo+Wm/RqjhSPM4xJ93BU9pJy0tWl
	w1T+T1vz+JEOleX3tbl24YZM7sLQnlVi6EcvnbOtDvZgIVkuaVPhDrmUyHAHcuSFNM4YFhdk/Cr
	QEU2AopwPPqwWYGG7PncJwhUjoIJskbU5Rtlm5vku2aXEA9tkYAi0Ny0Y6/WxbJ9+RXhJhTIJMW
	9SvL41nPYSC40PUkdPGAmEybU/LQGChW3qSY9JV1kkl7DjFmY9tZJeVoDxfkRNNznAiVkvim9EF
	vaJjsS5TiyrE6wjFmiDXwvbdsLAyV8qC/+V0j39Jj4bJDmtib5aluX6hu0ibXyLGqycwHvHUoOr
	kTa+QmN6m74SEQ==
X-Received: by 2002:a17:906:d10c:b0:c2e:2252:6ddb with SMTP id a640c23a62f3a-c513a5ea8a7mr1866364166b.10.1795909238683;
        Sat, 28 Nov 2026 15:40:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:37 -0800 (PST)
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
Subject: [PATCH ath-next v7 01/10] wifi: ath11k: free tx skbs through ieee80211_free_txskb()
Date: Sun, 29 Nov 2026 00:40:30 +0100
Message-ID: <20261128234039.2255455-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128234039.2255455-1-julius@bairaktaris.de>
References: <20261128234039.2255455-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_154040_707095_DDA7CFC6 
X-CRM114-Status: GOOD (  14.02  )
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

ath11k_dp_tx_free_txbuf(), reached for the HTT REINJ and INSPECT
statuses, frees the frame with dev_kfree_skb_any(), unlike every other
tx completion path in dp_tx.c, and so does ath11k_dp_free() for the
frames in flight when firmware recovery tears the rings down. This leaks
the tx status clone and idr entry mac80211 keeps for a frame whose
socket asked for status, as commit 29d15589f084 ("wifi: ath11k: Cleanup
mac80211 references on failure during tx_complete") fixed on three
sibling paths. With NL80211_EXT_FEATURE_AQL, set later in this series,
it also keeps the frame's airtime charge, which ieee80211_restart_hw()
does not reset, and a station whose charge reaches its limit is no
longer dequeued in that access category. ieee80211_free_txskb() returns
the charge of an 802.11 frame to the station it finds from the header;
the next patch passes the station of an encap offloaded frame.

Free the REINJ and INSPECT frame with ieee80211_free_txskb(), and return
the frames in flight to mac80211 in ath11k_core_reconfigure_on_crash()
before ath11k_dp_free(), which also runs at teardown after the radios
are freed. Neither HTT status occurred on the hardware below, and the
recovery path was not exercised; both changes are by inspection.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: commit message: the next patch returns the charge of an encap frame
v6: return the frames in flight to mac80211 on firmware recovery

 drivers/net/wireless/ath/ath11k/core.c  |  1 +
 drivers/net/wireless/ath/ath11k/dp_tx.c | 39 ++++++++++++++++++++++++-
 drivers/net/wireless/ath/ath11k/dp_tx.h |  1 +
 3 files changed, 40 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 766ae27306f43..34cfdedea6adb 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2341,6 +2341,7 @@ static int ath11k_core_reconfigure_on_crash(struct ath11k_base *ab)
 	ath11k_dp_pdev_reo_cleanup(ab);
 	mutex_unlock(&ab->core_lock);
 
+	ath11k_dp_tx_free_pending(ab);
 	ath11k_dp_free(ab);
 	ath11k_hal_srng_clear(ab);
 
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 083aca8ff355b..0e3b4e836001f 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -305,13 +305,50 @@ static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
 	skb_cb = ATH11K_SKB_CB(msdu);
 
 	dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len, DMA_TO_DEVICE);
-	dev_kfree_skb_any(msdu);
 
 	ar = ab->pdevs[mac_id].ar;
+	ieee80211_free_txskb(ar->hw, msdu);
+
 	if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 		wake_up(&ar->dp.tx_empty_waitq);
 }
 
+/**
+ * ath11k_dp_tx_free_pending() - return the frames a crashed firmware holds
+ * @ab: device being recovered
+ *
+ * The radios outlive the firmware restart, and mac80211 keeps the tx status
+ * and the airtime charge of each frame until the driver returns it.
+ */
+void ath11k_dp_tx_free_pending(struct ath11k_base *ab)
+{
+	struct ath11k_skb_cb *skb_cb;
+	struct sk_buff_head pending;
+	struct dp_tx_ring *tx_ring;
+	struct sk_buff *msdu;
+	int i, msdu_id;
+
+	__skb_queue_head_init(&pending);
+
+	for (i = 0; i < ab->hw_params.hal_params->num_tx_rings; i++) {
+		tx_ring = &ab->dp.tx_ring[i];
+
+		spin_lock_bh(&tx_ring->tx_idr_lock);
+		idr_for_each_entry(&tx_ring->txbuf_idr, msdu, msdu_id) {
+			idr_remove(&tx_ring->txbuf_idr, msdu_id);
+			__skb_queue_tail(&pending, msdu);
+		}
+		spin_unlock_bh(&tx_ring->tx_idr_lock);
+	}
+
+	while ((msdu = __skb_dequeue(&pending))) {
+		skb_cb = ATH11K_SKB_CB(msdu);
+		dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len,
+				 DMA_TO_DEVICE);
+		ieee80211_free_txskb(skb_cb->ar->hw, msdu);
+	}
+}
+
 static void
 ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 				 struct dp_tx_ring *tx_ring,
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 9303b5ba6e012..9a26de411e83a 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -22,6 +22,7 @@ int ath11k_dp_tx_htt_h2t_ver_req_msg(struct ath11k_base *ab);
 int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		 struct ath11k_sta *arsta, struct sk_buff *skb);
 void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id);
+void ath11k_dp_tx_free_pending(struct ath11k_base *ab);
 int ath11k_dp_tx_send_reo_cmd(struct ath11k_base *ab, struct dp_rx_tid *rx_tid,
 			      enum hal_reo_cmd_type type,
 			      struct ath11k_hal_reo_cmd *cmd,
-- 
2.53.0


