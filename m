Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E5A0606A69F
	for <ath11k@archiver.kernel.org>; Mon,  7 Dec 2026 07:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RZGq56Ha;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KMkpaJeF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=l2MxiZ7J7sAA9fLOrz0qi1p27FTjJTz+zcuVzujoePo=; b=RZGq56HaydVwW9
	slHXxpBE5VjeGPbq0xvaUIEGL8EVeQpcRh5t1aofKktQzYX0rQnWRibH+QIQ73KcxH5kl2TR+VO4A
	cSP2inz9LPjQw5oge8F42ddQ+d07vVLYxGmSpjCLE4c+wZsgCt8yX6X6bsWua8RR1UGVL59XBtbc+
	wQgrnWhEPyzz4xMhovheopqC+opXXvIvZx3AaVIUP+Yt9rfuT9qfLy9FFyw9bGlKcqoSKxdRVEPLl
	TpDsG2k+DaP+XHCRVkIs/Sl0/kyLJ4cTXx8zZlzxtRuEjgFtHwpSwTzpbxl3MfU2HRJ//k+sI1SSt
	2MHXbpnLg+g4yxlHZKNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT8q-00000004mZ1-08Is;
	Mon, 07 Dec 2026 07:28:08 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT8n-00000004mTb-3nsZ
	for ath11k@lists.infradead.org;
	Mon, 07 Dec 2026 07:28:07 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c50aaad19fbso357434266b.0
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 23:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628484; x=1797233284; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l2MxiZ7J7sAA9fLOrz0qi1p27FTjJTz+zcuVzujoePo=;
        b=KMkpaJeFIFMOlhgBo1G1HRaAsTsHlMOUEHNh6F4J445nm3K9f1+Bz7Ghv4M4pwAagh
         Yfc9QgMoTFVD5KxaEn3TvVv9/kXpMJvV37p+Drm998HBW/+QSoRcSRmzp1cUOUThB4vf
         CdYio6LHwHalt43/jHogbOEMLDGSfhA7GTx7tlLFXFx3EI+Wa95y2uQ0hsUxCIHAgsTx
         masF0fpDmNFh110VlkwUSQ+PZxFqEOv+mPBYBDZejyIFVg6FzWPzTWp/6IwglNE5FAWn
         OhEaS8rwJ4iFY9yFOqYLww6hTETyfzByaJovTbRgrRjglY2ycAzbskmm+RA1VASVxnXh
         lEsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628484; x=1797233284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l2MxiZ7J7sAA9fLOrz0qi1p27FTjJTz+zcuVzujoePo=;
        b=tdPMuO5EMrgsdyAWJqlKjK2E/oA2Ia82ERC7bOz916DdFXNXggRVeXIVvLmRAKWp41
         P/7eZ00zxR6ynm60ZbIZt8WVBBo4mbNrmkaDMAMRLRts40onSHCkVcdfWn+IP0FRBgva
         B5S7LRAd74SoboKzZAxt5879dgY5S1MUHRieWpEdivJRJ9Vl40VRy2i+tyBd/5umNWAD
         b5TBcJmxaWCv6qyDrRMnxRikguluxWdS4sWhc/gNpVWBgI/aVz5e1u78Zm6DXCOOXRVi
         nuFOOYlpD+YtrWWEF86ahlRVR4iI2kF0ky003LRiEOv3+ZTpLHUr7qk7tkTFzM5o+Y1N
         M5VQ==
X-Gm-Message-State: APuU4Z8eJq3XsQ4AGE12ewY5tmJyV802UNUHHw6kAqnE64whfYsXUSgK
	Mx7KVLB658H1zhUT5RNs/0TqBjuihkVo5SwWmgHOD/pPbvV4tiPcRqHY0xDK8e/qQA==
X-Gm-Gg: AZFdTZdifSaYQNAtf+bz5Y6QLTtOhFpLd5ybt4TwsY26kvnCpGV877GY93uHoT5qlum
	yv04tazhddmWb3G5Iqbbqrn1QAhQ/1xmh+zkBpMTNBwdzuwve4yNyhU091Yl46o8h3iC4QnAZFD
	VUbDL05dITO+tY6Ik+NpMwxFElNLlsKMEy7H4xZQbctSHB6I1iKcUDjZUNdhXiLrqJwMwNXNA3p
	QNadLOlrCGbXWbz5SlmsLvxtopwfhKk70eg2C/cPWxBCQ/rJTub93KQ85ifrzs4aUSMf53qwaxQ
	LCl7ZmtY5INRmBriIDrb+G55VWSwimmrzt0vvW4XjL8CNLySIhrRLQK1StxAI27sXkOFprj1Bcx
	lf2Qnf0qBUs+Yg/7J415iUsOyq0xeYQI3Ag/5zf2EimouBdf1sQGPLoo/fBoso6tL1u0sUFl7xG
	45fOG2KKSSEi4R2dfhl6PEcdK2tTqWoSTtcHuQNsN8wwR+9ojbQncly+YTa5cFCasFw16FzLkaz
	4ovJUAYsrJmSgB/ffjNKXti/C+M1p+doDfcmrrhh+SIUwYBGtCkrELarXQ98wmpr1g6iBJbnsOd
	EWzM9HqddioESABiwqbt5ZDIQ1fWXsqhnIrilXA1ulp6U2zmHIoJUJBbq47jpxhol2Q0e7iX8in
	VbeIygc0bAWWXHCoiI+l1z9ONYTbxFeTA+OxIIcCGZjPykSqbUVVFoL/PkMVy/NElQPWH17Br/L
	0Xiqq+ujlFRDbpmItBAJrGyjER/mtFXZlXZWu3/ekWkzdU+iyUi8isl4Lq8Ru4yER5aSSE4Msct
	8QRigv9LyzWjQ8ddxuKIBDEeIt6UqaJr689VA1B1LW60tzJ40t8HwshvHG/20Y8cwIqcXBHnmZV
	z7gEQs/wCFPwpwBgTvRmMt/NVnVvKpnZmgvB3/YpLkk=
X-Received: by 2002:a17:907:7ba2:b0:c55:4ffb:cd97 with SMTP id a640c23a62f3a-c554ffbd2bdmr166515666b.20.1796628483884;
        Sun, 06 Dec 2026 23:28:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.28.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:03 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Praneesh P <praneesh.p@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Mark Ruvald Pedersen <wabsie@gmail.com>,
	Rosen Penev <rosenp@gmail.com>
Subject: [PATCH ath-next v2 06/10] wifi: ath11k: prefetch the buffers of the REO entries ahead of their reap
Date: Mon,  7 Dec 2026 08:27:47 +0100
Message-ID: <20261207072751.1536114-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_232806_006877_30630E7F 
X-CRM114-Status: GOOD (  20.54  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The REO reap loads, for each frame, the buffer table entry its cookie
names, then the sk_buff the entry holds, and after the reap the
processing of the frame loads the descriptor TLVs and headers the device
wrote. Each is a cache miss, taken one after the other: the table entry
and the sk_buff were written when the buffer was posted and are cold when
the frame comes back, and the frame's lines were just invalidated. In a
profile of bridged uplink at 900 Mbit/s (IPQ8074, one run) the
instruction after the table load in ath11k_dp_process_rx() takes 0.72 %
of all samples, the ones after the first sk_buff loads in
ath11k_dp_rx_unmap_buf() 2.26 %, after the attention load in
ath11k_dp_rx_h_attn_mpdu_err() 1.10 %, after the source address load in
ath11k_dp_rx_h_mpdu() 1.01 % and after the load of the data pointer in
ath11k_dp_rx_process_msdu() 1.05 %.

On a cached REO ring the entries ahead and their cookies are already in
the cache, so start these loads early: as each entry is reaped, prefetch
the table entry of the one after the next and the four lines of the next
one's sk_buff, whose table entry the entry before prefetched; once a
frame is handed to the CPU, prefetch the first three lines of its
descriptor and the first two lines of the frame behind it.
ath11k_hal_srng_dst_peek_ahead() returns an entry below the head pointer
read last. The table is read for an address only, without its lock: a
buffer the table no longer holds costs a prefetch to nothing. Rings in
coherent memory, where each entry read is a read from uncached memory,
are left as they are.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: rebased, no change.

 drivers/net/wireless/ath/ath11k/dp_rx.c | 93 +++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/hal.c   | 27 +++++++
 drivers/net/wireless/ath/ath11k/hal.h   |  1 +
 3 files changed, 121 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index c15f1580bd8ea..06d6bfe15f784 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -3000,6 +3000,92 @@ static void ath11k_dp_rx_process_received_packets(struct ath11k_base *ab,
 	}
 }
 
+/*
+ * The refill buffer table entry a REO entry names, or NULL for a cookie that
+ * names none.
+ */
+static struct sk_buff **
+ath11k_dp_rx_reo_buf_slot(struct ath11k_base *ab,
+			  const struct hal_reo_dest_ring *desc)
+{
+	u32 cookie = FIELD_GET(BUFFER_ADDR_INFO1_SW_COOKIE,
+			       desc->buf_addr_info.info1);
+	u32 buf_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_BUF_ID, cookie);
+	u32 mac_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_PDEV_ID, cookie);
+	struct dp_rxdma_ring *rx_ring;
+	struct ath11k *ar;
+
+	if (!buf_id || mac_id >= ab->num_radios)
+		return NULL;
+
+	ar = ab->pdevs[mac_id].ar;
+	if (!ar)
+		return NULL;
+
+	rx_ring = &ar->dp.rx_refill_buf_ring;
+	if (buf_id >= rx_ring->num_ids)
+		return NULL;
+
+	return &rx_ring->bufs[buf_id];
+}
+
+/*
+ * Starts the loads of the reap of the next REO entries, which are cold by
+ * the time the frames come back: the buffer table entry of the entry after
+ * the next one, and the sk_buff of the next one, whose table entry the reap
+ * before prefetched. Only an address is read from the table, without its
+ * lock: a buffer it no longer holds costs a prefetch to nothing.
+ */
+static void ath11k_dp_rx_reo_prefetch(struct ath11k_base *ab,
+				      struct hal_srng *srng)
+{
+	struct sk_buff **slot;
+	struct sk_buff *skb;
+	void *desc;
+
+	desc = ath11k_hal_srng_dst_peek_ahead(srng, 1);
+	if (desc) {
+		slot = ath11k_dp_rx_reo_buf_slot(ab, desc);
+		if (slot)
+			prefetch(slot);
+	}
+
+	desc = ath11k_hal_srng_dst_peek_ahead(srng, 0);
+	if (!desc)
+		return;
+
+	slot = ath11k_dp_rx_reo_buf_slot(ab, desc);
+	if (!slot)
+		return;
+
+	skb = READ_ONCE(*slot);
+	if (skb) {
+		prefetchw(skb);
+		prefetchw((u8 *)skb + L1_CACHE_BYTES);
+		prefetchw((u8 *)skb + 2 * L1_CACHE_BYTES);
+		prefetchw((u8 *)skb + 3 * L1_CACHE_BYTES);
+	}
+}
+
+/*
+ * Starts the loads of the descriptor TLVs and the headers of a frame the
+ * device has handed back, which its processing reads once the reap is done:
+ * the first three lines of the descriptor, where its end, attention and start
+ * TLVs begin, and the first two lines past it. A line past what the device
+ * wrote is not read.
+ */
+static void ath11k_dp_rx_prefetch_frame(struct ath11k_base *ab,
+					struct sk_buff *msdu)
+{
+	u8 *data = msdu->data, *hdr = data + ab->hw_params.hal_desc_sz;
+
+	prefetch(data);
+	prefetch(data + L1_CACHE_BYTES);
+	prefetch(data + 2 * L1_CACHE_BYTES);
+	prefetch(hdr);
+	prefetch(hdr + L1_CACHE_BYTES);
+}
+
 int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 			 struct napi_struct *napi, int budget)
 {
@@ -3017,12 +3103,14 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 	struct hal_reo_dest_ring *desc;
 	enum hal_reo_dest_ring_push_reason push_reason;
 	u32 cookie;
+	bool cached;
 	int i;
 
 	for (i = 0; i < MAX_RADIOS; i++)
 		__skb_queue_head_init(&msdu_list[i]);
 
 	srng = &ab->hal.srng_list[dp->reo_dst_ring[ring_id].ring_id];
+	cached = srng->flags & HAL_SRNG_FLAGS_CACHED;
 
 	spin_lock_bh(&srng->lock);
 
@@ -3032,6 +3120,9 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 	while (likely(desc =
 	      (struct hal_reo_dest_ring *)ath11k_hal_srng_dst_get_next_entry(ab,
 									     srng))) {
+		if (cached)
+			ath11k_dp_rx_reo_prefetch(ab, srng);
+
 		cookie = FIELD_GET(BUFFER_ADDR_INFO1_SW_COOKIE,
 				   desc->buf_addr_info.info1);
 		buf_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_BUF_ID,
@@ -3063,6 +3154,8 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
 		ath11k_dp_rx_unmap_buf(ab, msdu);
+		if (cached)
+			ath11k_dp_rx_prefetch_frame(ab, msdu);
 
 		num_buffs_reaped[mac_id]++;
 
diff --git a/drivers/net/wireless/ath/ath11k/hal.c b/drivers/net/wireless/ath/ath11k/hal.c
index e5c35647a1367..fffecc077eacc 100644
--- a/drivers/net/wireless/ath/ath11k/hal.c
+++ b/drivers/net/wireless/ath/ath11k/hal.c
@@ -627,6 +627,33 @@ u32 *ath11k_hal_srng_dst_peek(struct ath11k_base *ab, struct hal_srng *srng)
 	return NULL;
 }
 
+/**
+ * ath11k_hal_srng_dst_peek_ahead() - an entry of a destination ring past the next
+ * @srng: the ring, whose lock the caller holds
+ * @n: how many entries past the one ath11k_hal_srng_dst_get_next_entry()
+ *	returns next
+ *
+ * Return: the entry, or NULL when the head pointer read last does not
+ * reach it.
+ */
+u32 *ath11k_hal_srng_dst_peek_ahead(struct hal_srng *srng, u32 n)
+{
+	u32 tp = srng->u.dst_ring.tp, hp = srng->u.dst_ring.cached_hp;
+	u32 avail, off = n * srng->entry_size;
+
+	lockdep_assert_held(&srng->lock);
+
+	avail = hp >= tp ? hp - tp : srng->ring_size - tp + hp;
+	if (off >= avail)
+		return NULL;
+
+	tp += off;
+	if (tp >= srng->ring_size)
+		tp -= srng->ring_size;
+
+	return srng->ring_base_vaddr + tp;
+}
+
 /*
  * Hands the CPU the entries of a cached destination ring from word @from up
  * to word @to, which the head pointer the caller just read shows the device
diff --git a/drivers/net/wireless/ath/ath11k/hal.h b/drivers/net/wireless/ath/ath11k/hal.h
index 82603a389bb92..45ac2391abd8a 100644
--- a/drivers/net/wireless/ath/ath11k/hal.h
+++ b/drivers/net/wireless/ath/ath11k/hal.h
@@ -944,6 +944,7 @@ void ath11k_hal_srng_get_params(struct ath11k_base *ab, struct hal_srng *srng,
 u32 *ath11k_hal_srng_dst_get_next_entry(struct ath11k_base *ab,
 					struct hal_srng *srng);
 u32 *ath11k_hal_srng_dst_peek(struct ath11k_base *ab, struct hal_srng *srng);
+u32 *ath11k_hal_srng_dst_peek_ahead(struct hal_srng *srng, u32 n);
 int ath11k_hal_srng_dst_num_free(struct ath11k_base *ab, struct hal_srng *srng,
 				 bool sync_hw_ptr);
 u32 *ath11k_hal_srng_src_peek(struct ath11k_base *ab, struct hal_srng *srng);
-- 
2.53.0


