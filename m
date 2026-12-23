Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EECA606A337
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jONbUrsE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=N8O9rw/m;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=U9GuamMi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=; b=jONbUrsEFIN9X8
	VbiG4pOxtTOFuiGdPgOzi1fKJsz4w1xbVJw3ilT5DjPSAp0tMbPwBGPKuWn7aibSixfacJL6z89GP
	M3WtnXSCcBzjkU1npa1VH+KpSbLviB0ABEv9dLUZk6eJPM0pXtaoinmLEPksMK1QucfJpgjWLfMMM
	gb2ZgMhMlEZsQHFFogIz5GvSSiPofdOXXEdp0bGD59Ib7S8VnSNKIAwK5PkqvwzBwXcFLMGs1AQ3p
	3aLRm1BwR4NCxf2IwyijqZdo0i5aPuAv8RNhXwbwwNGiZH16uWMj7YMMQOVJ11pap667WQjUk0Qq+
	LrbkY+eI/MWsqFDsipXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLTh-0000000DGn4-1KNO;
	Wed, 23 Dec 2026 12:29:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLTe-0000000DGm3-3gXO
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:29:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=; b=N8O9rw/mtu+cr4lEMOFXaGj4Gv
	1Lbg6erwiv6eKJoQ011hwOPnqW0ddiBmElWfsPsB1V53hAo+cRJu/mo7xYStXDHVOOPIa24cOT+Nw
	xJQf9vARJIcbf0yyRk+G3W7gWCqHB82lxlTfCfkI3qvwOjF0okHZ5RL/khjD8Iz0hLAMUTtQX6Hne
	z29hXP2PF4S9FyMojAruvc3ScD9pnPjcKW2FOZsNhYyvn7hvzB+aL75KOL8P+AIuzxuYhwwTIRmBV
	evoGG743iTwBwzSIGOrZdcCwZnpS/NPjq7+AxrdO5IYczM5oJ7CsfHPj+YaGCLZNadQcs/3M4TO5I
	MvRoNLtw==;
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLTV-0000000CCzV-3kU8
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:29:50 +0000
Received: by mail-lj1-x22e.google.com with SMTP id 38308e7fff4ca-3c3a4fd24eeso6015461fa.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028984; x=1798633784; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=;
        b=U9GuamMiQkCNBFrwt4t0QVfSO6LHz9cMiNfZoVHVITuelAAqVC6nlZNN18BpSenr6/
         6XKjsrllKwZ9XbAHHnj2OSqlOus5RAkTU0AyNn5Ne3V3arDVJ6iOL9kRoZjE7Dl0pxt8
         h/9A4ctr8xxzX+ZOLDbyMpEaxf/GYQb3z8jWJaIUnSxPVg/9hG9EmzXl28r9VtnjXDKX
         Q/Uop20ZfojLiUHwgVLS3I0OYYX1DSrR6FTDgwJHwBnoHeX6ruGB/i5EG5arozkfxE0N
         QCtxkqLd1mUegkqQS6YrRcVlSK/775ObHQmdPdbJN8to17x8kWk2aZTvMjvZF8q7QPD8
         N3KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028984; x=1798633784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=;
        b=CNYqBnmXf4q+afrQiqxaudIkKKoT5CkMftFIWq8IT2GJGnUN1EWfQO/Wyxs/IPgdqa
         uyRdT3u4mhehF1vyzpnk7pW8JUvAWfuMovUqXQqT+2T+PkRj5i40ATNjlKCgmg06sZ1p
         bHUnZxQYIUFunsRAqYvSQp50GHCI9kwIOSzPBdgz+4gZrFR7Wx+lz5d++MSxKtFbnDXA
         /LP6jW18iluLt0l35O+qthhU560e3eoYEjv8YokUSUYH6TcBgiDS/9vBFM6zYWeR3jCX
         sxm3Kmr61u4+m+hZx2UHCnDTVz3uK8bTz+b6ZJ1Nmk/PJZ3VwS9FeZbevLG0X2+SuAHr
         WQ3w==
X-Forwarded-Encrypted: i=1; AL+hErGCyYO9jRjCgofos+YneGCjb3Z53f+D9Algc0SYJRX6X9jO8FgJwJTAGAxffwfpw4nl6Lb1kFg=@lists.infradead.org
X-Gm-Message-State: AB4q+uEN69b364DMnEFIY56xIaF4Fu12ZZpnzlOYPGObKGYFj/Ku7A50
	NDm1332D0aMAzfnrOxxPUaNvRKKS0nD8mlrF35gRNFfys5udTExKHKY7F20rPB4OByiX+diIEhv
	kOU/iIuvW
X-Gm-Gg: AZFdTZexXtwKtxzHWaGGJf8NDsnwNTowuoZOfXeJsoChAvGklKLc6/70M3FQMBBOq2h
	NwAGMAhNr+5lBJaHHA/C4PQNIFyXsIiS6wRZ6EvJc9GwD5wnrE8J3vEC4E9YzQmc/XZcDs9I/gY
	3yvBLB0ea14V66baYpHBIGFKScae6O2kGETnJw3uOUhrJdXQKw+uvvAp81GH+lgYAl3X4NiUbTz
	FlXL+YWT75kLuJIV5gyrnyAnCBl4dy9+ovBMIFQObw2UtSOxQKJKmtSzW+Vl5hRly3Ra7N+pGhj
	gMfonpOS+ZPdYVUJjT/wZEAjVHpKyOjcNZ8Je0pcuuUaG9rX5T6kvMszRx425pfbZmDs9FDFaTO
	IIYAVUVcQIyn6ptyNTyNhdWk58/6e5MOKUC/3sR4NgzV5iju9q3rbwbFyahshw1E5VNh88eJGmN
	+CL87M/qknZAjrro+e5q1AT4YPDFqUj1eL52ngq0HINMn4gydEcYPmrpsXRLEgBtiEzPrJEJncA
	lwPL1Ft0F+DDChSPqQYmS0t4YP6uzOfgiZaXblzmWfv9+3qcM512so8SEfAOgREmHHjne+vtRZq
	mz4+lVIUNSEANxdfukAwONf+zfFuOHq1x3vC2bQj7mLTaeKKMo7NiTUFf5ZHEGKFpkkhkRniUAk
	Lwr4PSSmejo2mMZNAh8dZYEn/1cl3wiPAYtYg2+WtW6sdf/zbsoRpW553Cy3XHS6y0zVpyEPzSS
	Czill9+4AZUOAMd5c0OX95TKH6oWZA48kg/izvVExf/s+dGhDTYChx2Z6SMyaxikcftBEh4iDOP
	mcd7F6EnXRWj4KjeAsE/uGHqgkiloHlBrj1B5ZUEG1ZnbCtybH34VGa+L2zLAFb6fyKpW6fRigN
	ZibapX5HsnKB1F7n+t5lKLFBNxxh7MNv+A==
X-Received: by 2002:a17:907:60d2:b0:c59:a638:7767 with SMTP id a640c23a62f3a-c59ea8114femr344842166b.21.1798028516951;
        Wed, 23 Dec 2026 04:21:56 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.21.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:56 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 01/12] wifi: ath11k: check the payload length of HTT statistics messages
Date: Wed, 23 Dec 2026 13:21:41 +0100
Message-ID: <3de3404986ca10a3634fd6363bf04fbb8f5ff92d.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122947_032445_CADA4884 
X-CRM114-Status: GOOD (  14.04  )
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

ath11k_htt_pull_ppdu_stats() and ath11k_debugfs_htt_ext_stats_handler()
take the length of the TLVs from the header of the message and parse as
many bytes. Nothing compares it with the size of the message, so a wrong
length from the firmware makes them read past the end of the skb.

Drop such a message. The PPDU statistics need room for four bytes more
than the message has: for a control frame, such as a block ack request,
the firmware of the IPQ8074 counts the header of the TLV twice. The frame
itself is complete.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c | 8 +++++++-
 drivers/net/wireless/ath/ath11k/dp_rx.c             | 7 +++++++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
index 731f3ca867111..26a7fde8da8d0 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
@@ -4578,6 +4578,13 @@ void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 		return;
 	}
 
+	len = FIELD_GET(HTT_T2H_EXT_STATS_INFO1_LENGTH, msg->info1);
+	if (struct_size(msg, data, len) > skb->len) {
+		ath11k_warn(ab, "invalid length %u for HTT stats in a message of %u bytes\n",
+			    len, skb->len);
+		return;
+	}
+
 	stats_req = ar->debug.htt_stats.stats_req;
 	if (!stats_req)
 		return;
@@ -4590,7 +4597,6 @@ void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 
 	spin_unlock_bh(&ar->debug.htt_stats.lock);
 
-	len = FIELD_GET(HTT_T2H_EXT_STATS_INFO1_LENGTH, msg->info1);
 	ret = ath11k_dp_htt_tlv_iter(ab, msg->data, len,
 				     ath11k_dbg_htt_ext_stats_parse,
 				     stats_req);
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a55..17623496d968e 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1568,6 +1568,13 @@ static int ath11k_htt_pull_ppdu_stats(struct ath11k_base *ab,
 
 	msg = (struct ath11k_htt_ppdu_stats_msg *)skb->data;
 	len = FIELD_GET(HTT_T2H_PPDU_STATS_INFO_PAYLOAD_SIZE, msg->info);
+	/* The firmware counts the header of a TLV with a control frame twice */
+	if (struct_size(msg, data, len) > skb->len + sizeof(struct htt_tlv)) {
+		ath11k_warn(ab, "invalid length %u for HTT PPDU stats in a message of %u bytes\n",
+			    len, skb->len);
+		return -EINVAL;
+	}
+
 	pdev_id = FIELD_GET(HTT_T2H_PPDU_STATS_INFO_PDEV_ID, msg->info);
 	ppdu_id = msg->ppdu_id;
 
-- 
2.53.0


