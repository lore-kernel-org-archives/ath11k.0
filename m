Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9B2606A69E
	for <ath11k@archiver.kernel.org>; Mon,  7 Dec 2026 07:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GdD5B7qj;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MT8VpTws
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xgZ3qm8pC5qxo/+LnaPJrKmxUuc3f6KwenENUEYTFFE=; b=GdD5B7qjTJtA4q
	iNLKJ4UOUbNPmM4F4KSBf3FvXonKoVTINb2oysSHDP9txj/6y500gpVOEd7Gf/UJ+DKqvzDAJxF0v
	TeZuA21V1ip+grsvlt8CNCsj65ToBE/W4pj76eFy9XByJy8TqYi/pEC8MF52zZqjixsp0bgMuHYKH
	rs3psiN2Wne7qzhK0cq/rhpgvY3C9RLYPuxf4YM1ChtD5oSC0RcATGI9Ab4S6lOYxiSoTSUn6nyMN
	Do4L3hgD5Wj28/PrKrao7P38++jxt5jc4cuMcLwBCw8/+LpxlA8+M2ya97YF3u+lDTkAsa0QxMQ4j
	PaauC6YhGZKKfkmNrGhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT8o-00000004mX9-3pfH;
	Mon, 07 Dec 2026 07:28:06 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT8l-00000004mS4-3upy
	for ath11k@lists.infradead.org;
	Mon, 07 Dec 2026 07:28:06 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c5336a723adso233195266b.2
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 23:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628482; x=1797233282; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xgZ3qm8pC5qxo/+LnaPJrKmxUuc3f6KwenENUEYTFFE=;
        b=MT8VpTwsaYSNawjIeMQ6Aqes6CNU8x9NtCG4YsPK3uEC+sIYMAu4LTUNIb5xNTyub+
         Q1MNj2c4r+6S/ttPdMfD1QdiJa7NvCZpB7lhIqfWygNM6ASM6XXqd0ESwM/Rz8zt5k3s
         84nObN17Wn238WPzOEHV3QA9eKcCwBIYvLAgOnaAkcRkLocrwxyTfanB5niQOyeG4qWK
         Djl95dwT14f28KtHYEvb+sS+R/rpgDty7jM1bHcSVukIjK0KQYNszo0T60DUp9cCweBF
         oF7c6GhRJA/K6zrOYbTMTsOr6P4Vs/RuiNEGeyeyUNhTTLqFFmzRtNy7pnssf+YxnQ/3
         tpeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628482; x=1797233282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xgZ3qm8pC5qxo/+LnaPJrKmxUuc3f6KwenENUEYTFFE=;
        b=tiu143kM08F642AXILCsNNI3qAv9m4hZZJF+Q1Pp6D3h3xGNwfXQuC5SjNNihM2pjM
         99YKUHMs6gbqL+3yLa7Z5ymHWlHDkp4ZntQkiXL53KQtOCx5BfrSfNDSjaEl40sC6P3F
         dDloFqDBeChOxbaTR7zU9h3WlxCqu3yCPLyWnSJxhFTaV3m1H9q3br/DC5vewiyvjBIE
         eByr66twD6up9Y8yHHhxPh0TYFXPVpN4901xkcyZ02xNjVp5Pq+Gjrd60BO1bNl+mYzQ
         I3yofDFQP2hBW12NfpGc0fvUSXrRnOETT3PbTtZ1DtDaVjFJWt1N77zlmRcVtYzUuPxT
         NQAQ==
X-Gm-Message-State: APuU4Z/zKUKFcfdjqilqbpvyE4nx23UJXET8Hye2PHiZHtMY9J1z/usw
	vqJ8MG0OEIOTU3CRKCcVfQp9KjgjM7Wg59BCfpPLQMauxPUhyU7ph/StChMTWvlaZJJGmzlobhP
	uiHWHL//p
X-Gm-Gg: AZFdTZe5XVB5MAExRXqC33cnasvNOJRxg59A6bzmsae9M6HTSo9t+HAIWN5+FkwaUlh
	ZdSHiEDWc62aZfHa+yQPgFfcdWoUfW6AOZ0mRWPmeSAxghGYHkhjScyTNNq9X4BDLseovXbxAqJ
	qfR6XsxZGRULuOcuZilolBuSYAVC5lzyUpsBqJ8/BCAIOyhzY0Ext4Pm2UIIpjmxSSm6sRWEO/S
	kup7KOwtwt1hbnLlg539z80rJkSaGRINgcJJqp9ikXr9mpHDaE4VOphkply5lYsSFfGgJmo9umb
	E8FcCueS4GL6aQOk3iKXPrVSWMo3d6ji6BAbhFIdNy7fdljBdJjr0iPdfmgW9CusSc3aRSLTB9+
	ut1Ndif8j0TUparls2/sObZxIUy4UIbSFtiCvmD/bciMt8q2tSeTHbHpG+mbDsQKD0RflwmnK1l
	3b6RYgAORkDApwNJJLOEVjxt99WHxY0YHNbGP/JubEodmFy8ERG3Gv+f7vAk1Dqatr5Sj8cdMvn
	CrcY1mZCMjGaxr0yrF43HtRGacr9MKP+u1cV5Ml2xIICpOWl7gdCkLNcXbt222zrSAKGc3kW1WY
	yVf0mabMqXu4k/kb8tu5j5v90shlu9/iyVo7KmByNlGwwWDwKFFvGF3J1kA09srBnUHlXKbYKkR
	HDHFpzpwVsfr8MzGZ1k/1pBYiN58BZLx2WnIDnh84Bp0XeDy0k6YnVQlCYhDopufNBB5xldhd03
	vokLvyHdRKf0dgM/Nmm/VuQBzG4hxwN4uUXhFK+eZ8KEA5EzEpOHCuPUf3emDwbgL7oOZuUisVv
	kYada6agUE4kHQT4c4AeRKtyYE7WWzf4ArB2MuWbxEQVudY/fFoxhdr0K0YiOdYTsPEHjuNuYQe
	4mVkjgtpQFTc14doqP25WsczVyU7tnmihliWhce2bac=
X-Received: by 2002:a17:907:73c2:b0:c52:1b7a:5e5a with SMTP id a640c23a62f3a-c5261ecb316mr549913866b.5.1796628481948;
        Sun, 06 Dec 2026 23:28:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:01 -0800 (PST)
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
Subject: [PATCH ath-next v2 05/10] wifi: ath11k: sync a cached ring's new entries once per head read
Date: Mon,  7 Dec 2026 08:27:46 +0100
Message-ID: <20261207072751.1536114-6-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_232804_715970_7B0CE0C5 
X-CRM114-Status: GOOD (  21.03  )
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

The REO destination and TX completion rings are cacheable on the chips
with alloc_cacheable_memory (IPQ8074, IPQ6018, QCN9074, IPQ5018). The CPU
takes each entry from the device with a dma_sync_single_for_cpu() of its
32 bytes when the entry before it is handed out, and prefetches it then.
That is a call into the DMA layer and a cache invalidation with its
barrier for every frame received and every frame completed, and a
prefetch issued a few dozen instructions before the load: in a profile
of bridged downlink at 900 Mbit/s (IPQ8074, one run) the instruction
after the first load of a completion entry in
ath11k_dp_tx_completion_handler() takes 0.70 % of all samples.

Invalidate the entries where they become the CPU's, when a read of the
head pointer moves cached_hp: the whole range from the old head to the
new one, in one call or two where it wraps, in access_begin and in
ath11k_hal_srng_dst_num_free(), the two places that move it. An entry is
read only below cached_hp, so each is invalidated once after the device
wrote it, and a line the CPU loaded earlier, by a prefetch or
speculatively, is discarded before its entries are read: the guarantee
the per-entry sync gave. The range is clamped to the ring. Prefetch the
entries two cache lines ahead, which may run past the head: such a line
is discarded again when the head exposes it.

ath11k_hal_srng_dst_num_free() now reads the head with READ_ONCE() and
orders the entry reads after it with dma_rmb(), as access_begin does.
Rings in coherent memory are not touched.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/hal.c | 86 ++++++++++++++++++---------
 1 file changed, 57 insertions(+), 29 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/hal.c b/drivers/net/wireless/ath/ath11k/hal.c
index 98bd9e3f0aae9..e5c35647a1367 100644
--- a/drivers/net/wireless/ath/ath11k/hal.c
+++ b/drivers/net/wireless/ath/ath11k/hal.c
@@ -627,34 +627,54 @@ u32 *ath11k_hal_srng_dst_peek(struct ath11k_base *ab, struct hal_srng *srng)
 	return NULL;
 }
 
-static u32 *ath11k_hal_srng_dst_peek_with_dma(struct ath11k_base *ab,
-					      struct hal_srng *srng, dma_addr_t *paddr)
+/*
+ * Hands the CPU the entries of a cached destination ring from word @from up
+ * to word @to, which the head pointer the caller just read shows the device
+ * has written. Every entry the ring hands out passes through here once, after
+ * the head pointer that exposed it was read, so a line of the ring that the
+ * CPU loaded before, by a prefetch or speculatively, is discarded before it is
+ * read. The range is clamped to the ring, whatever the head pointer holds.
+ */
+static void ath11k_hal_srng_dst_sync(struct ath11k_base *ab,
+				     struct hal_srng *srng, u32 from, u32 to)
 {
-	lockdep_assert_held(&srng->lock);
+	u32 size = srng->ring_size;
 
-	if (srng->u.dst_ring.tp != srng->u.dst_ring.cached_hp) {
-		*paddr = srng->ring_base_paddr +
-			  sizeof(*srng->ring_base_vaddr) * srng->u.dst_ring.tp;
-		return srng->ring_base_vaddr + srng->u.dst_ring.tp;
-	}
+	if (!(srng->flags & HAL_SRNG_FLAGS_CACHED) || from >= size)
+		return;
 
-	return NULL;
+	to = min(to, size);
+	if (to < from) {
+		dma_sync_single_for_cpu(ab->dev, srng->ring_base_paddr +
+					from * sizeof(u32),
+					(size - from) * sizeof(u32),
+					DMA_FROM_DEVICE);
+		from = 0;
+	}
+	if (to > from)
+		dma_sync_single_for_cpu(ab->dev, srng->ring_base_paddr +
+					from * sizeof(u32),
+					(to - from) * sizeof(u32),
+					DMA_FROM_DEVICE);
 }
 
-static void ath11k_hal_srng_prefetch_desc(struct ath11k_base *ab,
-					  struct hal_srng *srng)
+/*
+ * Starts the load of the entries @lines cache lines past word @tp of a cached
+ * ring. A line past the head pointer is discarded again by
+ * ath11k_hal_srng_dst_sync() before its entries are read.
+ */
+static void ath11k_hal_srng_dst_prefetch(struct hal_srng *srng, u32 tp,
+					 u32 lines)
 {
-	dma_addr_t desc_paddr;
-	u32 *desc;
+	u32 ahead = tp + lines * L1_CACHE_BYTES / sizeof(u32);
 
-	/* prefetch only if desc is available */
-	desc = ath11k_hal_srng_dst_peek_with_dma(ab, srng, &desc_paddr);
-	if (likely(desc)) {
-		dma_sync_single_for_cpu(ab->dev, desc_paddr,
-					(srng->entry_size * sizeof(u32)),
-					DMA_FROM_DEVICE);
-		prefetch(desc);
-	}
+	if (!(srng->flags & HAL_SRNG_FLAGS_CACHED))
+		return;
+
+	if (ahead >= srng->ring_size)
+		ahead -= srng->ring_size;
+	if (ahead < srng->ring_size)
+		prefetch(srng->ring_base_vaddr + ahead);
 }
 
 u32 *ath11k_hal_srng_dst_get_next_entry(struct ath11k_base *ab,
@@ -675,9 +695,7 @@ u32 *ath11k_hal_srng_dst_get_next_entry(struct ath11k_base *ab,
 	if (srng->u.dst_ring.tp == srng->ring_size)
 		srng->u.dst_ring.tp = 0;
 
-	/* Try to prefetch the next descriptor in the ring */
-	if (srng->flags & HAL_SRNG_FLAGS_CACHED)
-		ath11k_hal_srng_prefetch_desc(ab, srng);
+	ath11k_hal_srng_dst_prefetch(srng, srng->u.dst_ring.tp, 2);
 
 	return desc;
 }
@@ -692,8 +710,15 @@ int ath11k_hal_srng_dst_num_free(struct ath11k_base *ab, struct hal_srng *srng,
 	tp = srng->u.dst_ring.tp;
 
 	if (sync_hw_ptr) {
-		hp = *srng->u.dst_ring.hp_addr;
-		srng->u.dst_ring.cached_hp = hp;
+		hp = READ_ONCE(*srng->u.dst_ring.hp_addr);
+		if (hp != srng->u.dst_ring.cached_hp) {
+			u32 old = srng->u.dst_ring.cached_hp;
+
+			srng->u.dst_ring.cached_hp = hp;
+			/* the entries are read after the head pointer */
+			dma_rmb();
+			ath11k_hal_srng_dst_sync(ab, srng, old, hp);
+		}
 	} else {
 		hp = srng->u.dst_ring.cached_hp;
 	}
@@ -835,16 +860,19 @@ void ath11k_hal_srng_access_begin(struct ath11k_base *ab, struct hal_srng *srng)
 		hp = READ_ONCE(*srng->u.dst_ring.hp_addr);
 
 		if (hp != srng->u.dst_ring.cached_hp) {
+			u32 old = srng->u.dst_ring.cached_hp;
+
 			srng->u.dst_ring.cached_hp = hp;
 			/* Make sure descriptor is read after the head
 			 * pointer.
 			 */
 			dma_rmb();
+			ath11k_hal_srng_dst_sync(ab, srng, old, hp);
 		}
 
-		/* Try to prefetch the next descriptor in the ring */
-		if (srng->flags & HAL_SRNG_FLAGS_CACHED)
-			ath11k_hal_srng_prefetch_desc(ab, srng);
+		ath11k_hal_srng_dst_prefetch(srng, srng->u.dst_ring.tp, 0);
+		ath11k_hal_srng_dst_prefetch(srng, srng->u.dst_ring.tp, 1);
+		ath11k_hal_srng_dst_prefetch(srng, srng->u.dst_ring.tp, 2);
 	}
 }
 
-- 
2.53.0


