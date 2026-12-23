Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A2B606B223
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s0MCt5DO;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QwF+//8q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CxFM+BlQHH88t6seQSvU+n3DirNodHcJnXAWkczJwIE=; b=s0MCt5DOI7CJVd
	k/Q7w6k5QthZ3sSUWEgEyRFH4X0y/fhVh/RTHDidAxoMY7SUkZlElttrpwjbbJwwkNw6rthnMy0rv
	JQMW38jcZaluPSCnVFNpm948cCddowHRyLG7frMs9iUHlNRsVSBDH87y43Da8yFH7SeKiSQCt4A8X
	KfpS09hvcXhr7MmEuDVeNxzXFp898tmNsmn+yaWKUf1SncUxYPtDTfzL0DA+ecao7TC7Roc9Bfkkk
	km59l7tAsOyLjnBeuQJZ4TyuA/yt0dqmO+XN3s3CcFPfcOMHDNBjB5MXzbUrf/tMwCwb9zF1exo3r
	GS9sFdUFcGDYaurZyfmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLk-0000000D9J5-3pQG;
	Wed, 23 Dec 2026 12:21:44 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLY-0000000D8ml-19Sh
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:38 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c59a3761303so290946366b.3
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028490; x=1798633290; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CxFM+BlQHH88t6seQSvU+n3DirNodHcJnXAWkczJwIE=;
        b=QwF+//8qaqDgrAW0CmrZCi4ROYYkzgVaTEuBIoAKqNRMvC5sxdthrmgDch7JPt4olT
         ADbpHaYQxLd8bRbx9+wBUNAA7MNvb+HFPcxtSleFBLPJtvQzqH056EvIC1cXGlIqoKLU
         SwhHNqvXFsPpz+6629nKSAx5ButJ+9X6i9VJtTZzFX/cC6Z9pXVhde0N3Jbv+9qnSEYI
         S/lOvuf7PR74xXMa7TXOs7jyvln/trwpu95hiKOEKdLJU1y71LvCzXrPfaqrRoF5Przy
         48uQS0sOKybkbGHXdeVwh764WRxO1+eKaawfX//7PF/Gyh5CC6kLdj0Gm49fJh2lueis
         zLDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028490; x=1798633290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CxFM+BlQHH88t6seQSvU+n3DirNodHcJnXAWkczJwIE=;
        b=WCqXLhyLvmsdolSTR2KRVcifUxKqXx4QXqlJAkdzSxj+Rv93X+HKL26IWabtJbjZtK
         LK1zZMWdM1VMvbKKv55x2kbCtCo/yb+RmoIAB2v3xrKhAjSml72kv72d8iwbAYTy3Ps+
         D8sM5HyaaxI43n6PixGkbKNB6XqUPen1IBVctvvjyA245adnapKjmUeqEeysDlF9sYk0
         6ipZum6Ldf72M4vtrkFLADr8J4QD3Hg3m9iVmI6c/d3rkCWnUDlaQbv0TVk1niQ3AD6s
         q8pCaVjDDrG3mUn3nzzrFfQmPwWxd04a4upb3Y9AhBSestahcyDiy5BMBgPG4rhQUPKe
         MRXA==
X-Forwarded-Encrypted: i=1; AL+hErFlsa0rJCe6bM4TEP5u0YX9e3jhI/p0XoNZg/LXXZFvI+5uAQ6zBR4Nd8s0fx5gxa1bsys9RjQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uEclScVLtH3Vcfv/Vpl+gmVlbDXEHozPD2KvUXCVr1B/PMr+Rsr
	hNXACcwnNABsRGQ1miqmVpyoTkADqnF6/G5UfEY5y0JlT7ONq5M/FxBdN0cHC57e2A==
X-Gm-Gg: AZFdTZef6ske/ntDwxcxiexSeNYfXZqH80lflSzEwKRjHVhigrxICCa+MEqxyR+BAS+
	ieBzf4hW4YhDiDcUYgz7IjJiH59S/PLfc+HOETS9PrQ8Qwl4xr22mWIqDKD8dcbos+Qp/fdq6nD
	SEBuGnIoVUYoyI3+iRpXoQZKY1NDE3wwNuSt3+YcLk5M97004n8Q1/MI2WJgJ3xDrPdUzptBHmX
	pJpI+OXaaW/5ugCa+4ERiw7jgSN2Z1X220IgEnSG9HJQEOxiQb8Lp8HDsZpxw3hRENqfHUa2ZY/
	Ydd2spcjLJ+hLLQRg9H1o9l/1j0TPEQkBkKNTKhOEwWS/n0pp7nciWPFwxBAs1EzqhygoB+ODSA
	GAfLHMH2mJyE2GthM1essAXnO87yk5ksb3IHNJ3TpIC09Xs4wGvNqojjM/5icK1KcgKNcSSPstC
	xwH5R402wc7zbuB9a9rM688dUgTZzFoGzMlXo8Y97wYTJ7pN3ahrKJoVGhQPUxGKLJEWgALTXwc
	UERsS3dKDzYJMNCk09NuYv+exBijO9wGIqSFzJB72e3TOobQRan9+Ty/rWgoHnlv3c5zoYX7pbq
	X4xVz5vi9K4S7GBcRssg4k3WZWojX1ldHzeiw71nG3An5BcL08wLSpOuHQXWprEVRl85lDXT3UK
	pUjUI1hyowR8lLglJTIK5NBAW12R7mV6q/JMZ34hPdqv6mRdAzZQm4ulOzf/sRdN4ZLp2nz7g2L
	jrERDxgCCfHXwImuB8k98jrC8N8mfYh9ugY/UnC4wLKwhB1pbXr2emqJ1qnyQjyzgwJSrhUBPAA
	4dpDy8pR+Mv4b7+ap4Ca2Xe4sVuE2aeY4OPKnm2rJh2TieC5ar4dRT/uhrJIrEJM5HmfuMr5Jgr
	2b3m/yX19l9f5Su6pMpjx1NnM+ESZepRYw==
X-Received: by 2002:a17:906:7311:b0:c59:8939:43d9 with SMTP id a640c23a62f3a-c59ea82d961mr385677166b.41.1798028490560;
        Wed, 23 Dec 2026 04:21:30 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:30 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 03/11] wifi: ath11k: restore the filter of the data ring after monitor mode
Date: Wed, 23 Dec 2026 13:21:18 +0100
Message-ID: <1863cca0c22af93efa7686af7e897e0744cf5efd.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042132_451729_5731B740 
X-CRM114-Status: GOOD (  12.94  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Chips without a separate monitor ring, such as QCA6390 and WCN6855,
receive a monitor's frames through the ring for data. When a monitor
starts, ath11k opens the filter of this ring for all frames of all
networks. Nothing closes it again when the monitor stops, so a station
goes on with the filter of the monitor until the firmware is restarted.

Send the filter for data then: unicast, multicast and null data frames
for this device and block ack requests, as ath12k sets it for WCN7850.

Fixes: 701e48a43e15 ("ath11k: add packet log support for QCA6390")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp.h    |  9 +++++++++
 drivers/net/wireless/ath/ath11k/dp_tx.c | 11 +++++++++--
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 84f66839f0c6d..aced5ad0f4dd2 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -975,6 +975,15 @@ enum htt_rx_data_pkt_filter_tlv_flasg3 {
 		HTT_RX_FILTER_TLV_FLAGS_PER_MSDU_HEADER | \
 		HTT_RX_FILTER_TLV_FLAGS_ATTENTION)
 
+#define HTT_RX_FILTER_TLV_FLAGS_DATA_BUF_RING \
+		(HTT_RX_FILTER_TLV_FLAGS_MPDU_START | \
+		HTT_RX_FILTER_TLV_FLAGS_MSDU_START | \
+		HTT_RX_FILTER_TLV_FLAGS_RX_PACKET | \
+		HTT_RX_FILTER_TLV_FLAGS_MSDU_END | \
+		HTT_RX_FILTER_TLV_FLAGS_MPDU_END | \
+		HTT_RX_FILTER_TLV_FLAGS_PACKET_HEADER | \
+		HTT_RX_FILTER_TLV_FLAGS_ATTENTION)
+
 struct htt_rx_ring_selection_cfg_cmd {
 	u32 info0;
 	u32 info1;
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index d0015ace5db21..f0fbef4e335bd 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -1225,8 +1225,15 @@ int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset)
 						       HAL_RXDMA_MONITOR_BUF,
 						       DP_RXDMA_REFILL_RING_SIZE,
 						       &tlv_filter);
-	} else if (!reset) {
-		/* set in monitor mode only */
+	} else {
+		if (reset) {
+			/* Back to what a station or an AP receives */
+			tlv_filter.rx_filter = HTT_RX_FILTER_TLV_FLAGS_DATA_BUF_RING;
+			tlv_filter.pkt_filter_flags2 =
+				HTT_RX_FP_CTRL_PKT_FILTER_TLV_FLAGS2_BAR;
+			tlv_filter.pkt_filter_flags3 = HTT_RX_FP_DATA_FILTER_FLASG3;
+		}
+
 		for (i = 0; i < ab->hw_params.num_rxdma_per_pdev; i++) {
 			ring_id = dp->rx_mac_buf_ring[i].ring_id;
 			ret = ath11k_dp_tx_htt_rx_filter_setup(ar->ab, ring_id,
-- 
2.53.0


