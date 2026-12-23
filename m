Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5192C606A31A
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KEqM3oaR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=qXIHgyEj;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vk1olRrp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=; b=KEqM3oaRiVALii
	FKbTY3vzAv1J4rJ3+RwCAbbc3XiIn8AcEJJLY26SB+O5SaQP300h/KDZ4ZpKcEG0PzjRkf3vDcZ0V
	sLGFqQ4h9jMq4oMCiAItZi7IoD+KiLZFftxI7WVXWqEeYK/bk4FLs6AH5vdo+8LQ/eq0+smRW9Qkk
	nCosPjSvmPqeq9aum/LsCJL+yR52nvxdNHtNDqYjJxoD/7BLD7JiDI85LTNOJCRyR8dsrDVBFqKMY
	u1KiKO05zwn6IH85IzEtN/oeMcQhtyh3im8zx/qgNKRQtwSyZnFyT9M4SjzABnsRBtO55SRK7Q8tm
	boEZ79N3PUYcWdp7HqPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLTF-0000000DGYQ-0LLv;
	Wed, 23 Dec 2026 12:29:29 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLTC-0000000DGXE-3G64
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:29:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=; b=qXIHgyEjGHweOcIbdj0UqIQFU6
	VnghdQlUmiV60SkRqH35OcPt++xWIclYFNFnJN+itlYBaNvQdGRFCRQ+bD5qeiHGslWdNDjHvTB8Q
	ElsG6ZSV6TLdSn+Sj36sdYdAI4U8+bUb3JQ91D+yWxo/RaElMZykjksXv/+6Nsl1OelMbUqTKUO6Q
	hrr7cPv84Yk9by83YxbqkuJLyX7BqPCQVEBq/F52DKj57gxecijd2K6rMcVmXmN7mdy7LbHur56qH
	dY3GMbgoUeob/5StEbUL2oUSBxNSIKzeiZzRny3vTo4XstoKXWJwI6aZQEcrp0gCfxMpF/HYi+dXf
	f1BblZ1A==;
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLT9-00000008B9f-2j8h
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:29:25 +0000
Received: by mail-lj1-x230.google.com with SMTP id 38308e7fff4ca-3c31049793dso9225161fa.1
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028961; x=1798633761; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=;
        b=vk1olRrpcQDGlC9cj458DHOrYwk07RXVLAamfDSEJtsfoGIMWM+2nATpL7bKB9AGuX
         L8o8UlraCTXS9K65UKWtssaMrP16kaQ+NJoxSB4B5eGLV4oacG8cy0q1DGLvoupq1kaN
         57IozchaUPV94emUEwE1j769KvMOicosaymkXnVz6wxrmoBjoB4Rn2NOM1L9uNCOHDmD
         Kz4xB2GP6+JHndX6CqC74qlWdRLrnw1jAOPio5MKD3I1MVJBmhKIyWZuPo0IniQ+N3Yu
         joxCAzgX4BJQH3/ev5FB+ShxsBXwUMaYcTowHphz7xG2Zqj2ctDaH9feFTG24PIzMPna
         3/Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028961; x=1798633761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=;
        b=Tqr3C/jlOP2rHfAtc09MED8yo4zpTCgY5XgXlMD8dhBPZmD+ANTZKVxAxA3z9X4wV8
         njyWa/kqOT2+EzHr/IeDwjb46WD4qdbJRqO3ZiTFJxt8cXRyIkT141VhcU6EBFsHVEtd
         1V2lOMXHgmN33l9GtFXBCm+2UawcHPj0O+xxhcRCsdj5zF13QmutPshZuXz05JHC92T/
         5s6XlKkIdFjxVDgM+3lb6gm5CqqNAuNG4MRcOu4m7YrRGMhiPH+4Q2B2vn0usI0bYXK2
         pqUdIxxiQP6s6B4neXIE0vcbrmXscCDAqIUChLwWj2KQWs9DOtQDY6Kjw6JQwuKWdL7z
         Bz4g==
X-Forwarded-Encrypted: i=1; AL+hErEbfuBIXVYhDdS7rKG+qGxMQJbO3kqNzAWmZn32vWdxfZEfEZ4vH6j71YWLbBRnL71vdm9ZWTM=@lists.infradead.org
X-Gm-Message-State: AB4q+uFtdz+2rIwdXRTEl4OzQ79fEpkCFyYOSV1PtsV4g6rZsxPcuyhC
	R7XlM0qcvC3eSFrI2oeoCpeUJP2WEjAI/3zUYbtvyIIngwvADVJhF65MHDpVfZGdS6Ps3TrczPX
	JSu0MTTBa
X-Gm-Gg: AZFdTZcExvjq55QiTcARRYigkjpmuqf1UAKsoQeNgfDqIZNXD6wjICUuoKT9HXbq02W
	NgZEt3AafpF4/fmmPpIrMocCP7dFsTQF8P/CcNNoigweQU7mcP+LgXbpTd3qq+uKcv6xTeWtrHZ
	lLF1nufIJF9a9GcADjaqbBRK+Q3goQ2BRTRTGYJt+cG1jFp0jqb8HhbMBwEDjXYsFpf50K870Hm
	l8kR8kWTSAJJFBfQGMXmeyo+vmZhTeuZeSa0BWs7/zVaOZV/+f0k6ADoavbeWNT0MI42bCrroMN
	G6xSrUJRcfE6CNDIXMs+QArZkjlqYDZDpEzVvCvkdOJYsKQ8Cs+MxBOaNJWS6bgx6beg5FVV+Lf
	FmWsFIp8pWjJIQsHpL9Bc9nzJO4LwtRjHYyYFcVJp/Gslxv5eZtjFSIlAZhGO5KvwDAUaoi0GoO
	khm2/PBE6TeXgLRQ+KuMe3zPBWjzSPofaclEyyM4Z+Hqgbg6LLlFaogJCstUJj+K6AUIK7MckDX
	sk1LTCixCMPMgrr4Q7fuSheBPPAUW/0Cr/XyXeYGQSuOadmoboi1MVF+o5hzczYhfAeVKxNPcdF
	3yCwxtEtEyLuJhbUm9CLRBJGyKJM1ESPlpxzVBDVIsLwWVi8fu8GxMUfvONrRXyk639lvZk5YvA
	+x7f6ep1/gbcaA46sL+umugaeL/FuvCvgwREyQVv4xqn0E8Ajn0MQ5ef0bhOIvG7Hr0R+ZZ5hj0
	7qIE4zaMsoqEPU60Bx+soTOd53i0rcwYqm8HTaNfxPip1ObDLwkKYOd70Q+y4GDc5BLUrCoX4gw
	mSawk9BanoHkrM4zKfAzUhVJ9bMP6olgyTyPvAxR4NjEZRSoCnBF3qRtn6nqu4iZVnpBQabnG1C
	hS5tuWRwvoPOmd+pLTsYI/5RsGFU2M7hbA==
X-Received: by 2002:a17:907:7b9d:b0:c55:fcb3:abd0 with SMTP id a640c23a62f3a-c59ea7f8d0dmr379385966b.27.1798028525944;
        Wed, 23 Dec 2026 04:22:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:05 -0800 (PST)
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
Subject: [PATCH ath-next 09/12] wifi: ath11k: trace the whole packet log message
Date: Wed, 23 Dec 2026 13:21:49 +0100
Message-ID: <8dd298de668210e963e98745e82ca392f865e6fa.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122923_713695_DAD5BCE3 
X-CRM114-Status: GOOD (  10.63  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An HTT packet log message is a 4-byte HTT header and then the packet log
header with the log. ath11k_htt_pktlog() looks for the packet log header
at the start of the message. What it takes for the size of the log is
the number of missed entries, so the trace event usually has no data.
When entries were missed it has that many bytes, which can be more than
the message holds.

Trace all that follows the HTT header, as ath10k does.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs.h | 10 ----------
 drivers/net/wireless/ath/ath11k/dp_rx.c   |  6 ++++--
 2 files changed, 4 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs.h b/drivers/net/wireless/ath/ath11k/debugfs.h
index 859071938a655..d0b0b53c28ddb 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs.h
+++ b/drivers/net/wireless/ath/ath11k/debugfs.h
@@ -88,16 +88,6 @@ struct debug_htt_stats_req {
 	u8 buf[];
 };
 
-struct ath_pktlog_hdr {
-	u16 flags;
-	u16 missed_cnt;
-	u16 log_type;
-	u16 size;
-	u32 timestamp;
-	u32 type_specific_data;
-	u8 payload[];
-};
-
 #define ATH11K_HTT_PEER_STATS_RESET BIT(16)
 
 #define ATH11K_HTT_STATS_BUF_SIZE (1024 * 512)
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index c361472fd40a3..d3d812408b9cf 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1616,10 +1616,12 @@ static int ath11k_htt_pull_ppdu_stats(struct ath11k_base *ab,
 static void ath11k_htt_pktlog(struct ath11k_base *ab, struct sk_buff *skb)
 {
 	struct htt_pktlog_msg *data = (struct htt_pktlog_msg *)skb->data;
-	struct ath_pktlog_hdr *hdr = (struct ath_pktlog_hdr *)data;
 	struct ath11k *ar;
 	u8 pdev_id;
 
+	if (skb->len < sizeof(*data))
+		return;
+
 	pdev_id = FIELD_GET(HTT_T2H_PPDU_STATS_INFO_PDEV_ID, data->hdr);
 
 	rcu_read_lock();
@@ -1630,7 +1632,7 @@ static void ath11k_htt_pktlog(struct ath11k_base *ab, struct sk_buff *skb)
 		goto out;
 	}
 
-	trace_ath11k_htt_pktlog(ar, data->payload, hdr->size,
+	trace_ath11k_htt_pktlog(ar, data->payload, skb->len - sizeof(*data),
 				ar->ab->pktlog_defs_checksum);
 
 out:
-- 
2.53.0


