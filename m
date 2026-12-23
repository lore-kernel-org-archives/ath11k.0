Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB60C606A336
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 03:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=faioo1GH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=dpVah3Tg;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ypMKkc1f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KMHJjpy193zsgHMS9rUk8QZq1G6UJYjuxBsKwuGgg4g=; b=faioo1GHPAxOIT
	wzgNIAFYN37GnDPSiZgdWjQJindY2jwAHszxsBeHg3Jq3SY9vo82n7tII6xzB8DSmG9RxZDlUsnWa
	3mMq86K9UkO8/ZXPMl9xqHtGN9emiuiXdHuCYPQp21v1ykLi5f4rYWDv/adL3xCYtAxEZmn88jh2M
	xmOk7l85P2AtivHlVY7BuRNz1PxK3Yj8WjkDnTrqPNwvwj1dvK6d8iTzZ43MaSCZmTgWWcwK6+4+o
	Vhq9WkYHXCwxmAB9z80XqfRrPsUn41EGdQMNCEGVbBybg81VZrAI0kZBqNVjvg9rygRckRu7P1rG5
	jApsJ3rWjF37cIZc8H4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbu-0000000C1Nv-2mx9;
	Wed, 23 Dec 2026 03:01:52 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbs-0000000C1FY-14f6
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:01:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=KMHJjpy193zsgHMS9rUk8QZq1G6UJYjuxBsKwuGgg4g=; b=dpVah3Tgul8kht9wPAcTjMquaE
	DzeyjDmDHRrtQYgXQawqlhNUSyVlsE2sNNbg+21k38dXBlYsOO4T85VsFOfKNFliYeCd4OJSNwXQR
	9RqWq6ar55KU2oyuXVFmvBMevVF+zVAyBBjuE9SsFTukjildDq8HGzOQWxN4NvazRgsfTewUQcUuY
	C0o5kz15zNGYXiqCk2HXHALW5UZ45SrTiCXVMSGrpupsVa58cCK4Rz5RG0n0SW3lzLN+puTQLszRh
	ZLgSTObN7CHKMQkY53ZbAdrmckrCqMAcRrrtZQUbXHaN5Q7m+YS0gKV+whC+xzvMm/WykzvOQHKUl
	fXd5K8kg==;
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbS-00000007040-2oN9
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 03:01:46 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c56c646b924so222142666b.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 19:01:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994881; x=1798599681; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KMHJjpy193zsgHMS9rUk8QZq1G6UJYjuxBsKwuGgg4g=;
        b=ypMKkc1fiaFX4F1+fvsgM5BIdBfcAVJgEqzfAoubT6cE9iEjL6zQ3xe6y8/B5Za6KC
         cOoeefjOZpnNyXntfER5Tas5pPUkq6kJW+gV2FVl3Psz9dOZzcaIx9Bn6Wiswho+6Od/
         keTDWBdsYFz8UKmT799z2FusdB7t03uTxumGua1PHuVcxB74I4wcWKYiGa6bjinLEv+v
         uyo+oEqGjb89Cf33OUyfr78gMe85CeSLfcp9TuqnhxXypsWI6fhv8YtINefb+yZh365f
         No0U5C7puIpcfVGjql2AFNePLJ6RlGnuDRjYb7gGkOSJZ19l7sfauQrw0fNH67q8sVRM
         OAGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994881; x=1798599681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KMHJjpy193zsgHMS9rUk8QZq1G6UJYjuxBsKwuGgg4g=;
        b=B50WRePnz7zYHnK/K8AZ7zqSgctZvS6ZJ4f4bLz2K2WZx3KZY/3Wt77xgr4k42UP9H
         qzhfS8y6Xaa1oIpgMJ/WyGuDwZioGb0qfMoPRHjGLCJfnlVqxmhmxWwu7XG6DgGnbf+v
         Eu1hzX1poOtGC3kK1mXam/K7xm6tvQMn8n+0EoxTwvf3rEFIviaR6H2Jx19PWw6QhMKA
         I4bGfjLMqs6Hn9K58fAbs5AT45KxlA50P0fnacjn/KpaSCoFz3jL3jRR6ckA/FgNLrPt
         MBaR0K4IRaahZ61GFVarGydBunXiFaeN8KW3EbJ77k95ZzZ10g+fH6mtzUpIvVVlplOW
         4B7A==
X-Forwarded-Encrypted: i=1; AL+hErGwwsBB5NwyJnJCHI1xsA+oajafXKc4p7Y0lEQLA2hj6KI0wagZWtDfNUpHdT/gngVqfqDVXSU=@lists.infradead.org
X-Gm-Message-State: AB4q+uFJwB6GOlbL71zWmcsGkPh1PE7dS4O0QeKRw1lHqyasM8k60aSf
	qxkMHXVj95pCFiwtAqqzgUExtBxrA79NkMNyLCRxwz/BclQgS4BoW1oe1EnVmD6sIg==
X-Gm-Gg: AZFdTZcBbuWwBZ1UDeTb9od9MXaxrBF8UvOVxEAOZBwCQIEyavn6iMi6WM1P81VsaUZ
	nEaPqrAGXtpoTBLZqqGTmMD1mvFQDvHMQ6rIaH0qazhY1k14JfVPO6GjUWo1gGPgxSuvWAobs1d
	bGsBJBjSBxv83FqNtmfJ5X4spmAm/SRezwW2nwjHsuPFvel4mJmrJ0ce3QaLAGX2aR4PlFEJlI+
	9s+VatQUiv8Sppikxj50IqQiTuHTzZnbQEIxDL9HZp+sBOkZj3qoupDht3+l2IzbSlGtZARJ4bI
	SANaMWKdGE6zHoKBpWGa9/KGnPyvW4cuIR3GVj8Bn4EcHWI6ux1SHfn32uOofFZ9/x4SArTBzVD
	Cwi5hVvLRDjmvLEnb1UHZ+h1Ek8PZnSxcaslph0SHsJ9fvdtZdM/foRtJkoCxb/6QoMWcQ/fRm+
	NJm4XE7xGdFgYWOuTZCXf6qKiuM8qTjJhG2SB7gFDeekHxXiotGd+xu1cSZPt4lvsfZYIvAun2R
	pHQwy4m015PjJXaivvsmRqo+WV7YoSa2Ubi1yvIFspHRExFLQJjd+v9cMvqy7+o6JPdfXFoZNf4
	fhHM7VZivNWVSS/lGlAZ4VbfPCtJTOG78sf8a3Oh2Id3q+Xi00pVsDuYodie9DdbzcKvnv+UxGq
	TmJNutJfE9uZtwJy+Ik6pk+aGdn9vHgvj6qnBpTPK/k6vZUhJph9OcvCl4Xfiorm3JEjqL4cW4Q
	+4/fOA3KF9kerx40lkuL3i/sTxdtsKRKIz4wShQGb6aSW8U9kPvupClt7w2zMxNd2VH16R6ydn5
	PV8KWdKyg4/kgs75I+kwJ8SR81a3MCe6wSaESHg3wi8S77drzcJX32Wy1xCKMy/yVmBQhBCZw8J
	e1jDElbDVzF0WBMLnC9+btkwwpChOj3qEA==
X-Received: by 2002:a17:907:3da3:b0:c52:750d:881c with SMTP id a640c23a62f3a-c59ea945d0dmr260371566b.42.1797994881362;
        Tue, 22 Dec 2026 19:01:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:20 -0800 (PST)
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
Subject: [PATCH ath-next v5 13/15] wifi: ath11k: check the RX error codes before counting them
Date: Wed, 23 Dec 2026 04:00:47 +0100
Message-ID: <22c1a2b966d24ad2ed896b75aafd09162b568802.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_030122_717036_D8072EFC 
X-CRM114-Status: GOOD (  10.11  )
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

The error codes in the REO and RXDMA descriptors are 5-bit fields, but
soc_stats.reo_error[] has 15 entries and soc_stats.rxdma_error[] 14. A code
above the last one the driver knows increments a counter behind the array.

Count only the codes the arrays have room for. What happens to the frame
does not change.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c  | 9 ++++++---
 drivers/net/wireless/ath/ath11k/hal_rx.c | 3 ++-
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 426ba22c6de93..0dd7fa0d11cf4 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -4155,7 +4155,8 @@ static bool ath11k_dp_rx_h_reo_err(struct ath11k *ar, struct sk_buff *msdu,
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
 	bool drop = false;
 
-	ar->ab->soc_stats.reo_error[rxcb->err_code]++;
+	if (likely(rxcb->err_code < HAL_REO_DEST_RING_ERROR_CODE_MAX))
+		ar->ab->soc_stats.reo_error[rxcb->err_code]++;
 
 	switch (rxcb->err_code) {
 	case HAL_REO_DEST_RING_ERROR_CODE_DESC_ADDR_ZERO:
@@ -4226,7 +4227,8 @@ static bool ath11k_dp_rx_h_rxdma_err(struct ath11k *ar,  struct sk_buff *msdu,
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
 	bool drop;
 
-	ar->ab->soc_stats.rxdma_error[rxcb->err_code]++;
+	if (likely(rxcb->err_code < HAL_REO_ENTR_RING_RXDMA_ECODE_MAX))
+		ar->ab->soc_stats.rxdma_error[rxcb->err_code]++;
 
 	switch (rxcb->err_code) {
 	case HAL_REO_ENTR_RING_RXDMA_ECODE_TKIP_MIC_ERR:
@@ -4435,7 +4437,8 @@ int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget)
 		rxdma_err_code =
 			FIELD_GET(HAL_REO_ENTR_RING_INFO1_RXDMA_ERROR_CODE,
 				  entr_ring->info1);
-		ab->soc_stats.rxdma_error[rxdma_err_code]++;
+		if (likely(rxdma_err_code < HAL_REO_ENTR_RING_RXDMA_ECODE_MAX))
+			ab->soc_stats.rxdma_error[rxdma_err_code]++;
 
 		link_desc_va = link_desc_banks[desc_bank].vaddr +
 			       (paddr - link_desc_banks[desc_bank].paddr);
diff --git a/drivers/net/wireless/ath/ath11k/hal_rx.c b/drivers/net/wireless/ath/ath11k/hal_rx.c
index 75f7b8d8a0d79..e60a0d73a4d72 100644
--- a/drivers/net/wireless/ath/ath11k/hal_rx.c
+++ b/drivers/net/wireless/ath/ath11k/hal_rx.c
@@ -328,7 +328,8 @@ int ath11k_hal_desc_reo_parse_err(struct ath11k_base *ab, u32 *rx_desc,
 				desc->info0);
 	err_code = FIELD_GET(HAL_REO_DEST_RING_INFO0_ERROR_CODE,
 			     desc->info0);
-	ab->soc_stats.reo_error[err_code]++;
+	if (likely(err_code < HAL_REO_DEST_RING_ERROR_CODE_MAX))
+		ab->soc_stats.reo_error[err_code]++;
 
 	if (push_reason != HAL_REO_DEST_RING_PUSH_REASON_ERR_DETECTED &&
 	    push_reason != HAL_REO_DEST_RING_PUSH_REASON_ROUTING_INSTRUCTION) {
-- 
2.53.0


