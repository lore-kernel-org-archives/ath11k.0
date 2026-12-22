Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9AA606A33A
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 19:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cjT+fpdS;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=m/vREDa7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v+1uF3T1V2AqXAUd8h2ZqsDJCMVA4qYKXRGf8s3qZzo=; b=cjT+fpdS4oVbIR
	9fOfFy2etiKY1zpNpNrZpJCgcJOfwEgUVpt5wLiyc8rJbEtoEu3aUGSONAutj7gxeI98w6TfSA3iZ
	IUxdfCQQX1sUmv0G6I0fastds5EDcTV4vs8iCltKb7VrakKQ//YAY1axkdthmNzUhXm+4bAEt5L9S
	y6UFdrlWC4LLKhCNinlwyk0q0wYn0IKRxNYELtirDmfmCfaNVjWdbzmruaCTAGPwagKpvX3CEuJSd
	t71hM2N6N7tT2YodwJk9NNQSq/h22PvZjr3H7JnsMzHd6XFr00SycpyAj+Ttr/2jvQMYZieKvqxgf
	BWBRiKQdhQJeSmkwTiuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Rl-0000000BMAC-38RS;
	Tue, 22 Dec 2026 19:22:53 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Rj-0000000BM5Q-0O0M
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 19:22:52 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso1291103a12.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 11:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797967369; x=1798572169; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+1uF3T1V2AqXAUd8h2ZqsDJCMVA4qYKXRGf8s3qZzo=;
        b=m/vREDa7APiu3AwgHEM1g8eCMP1J0pFh20BfeXezVTxWbIUpHiZfBN3L4xgsT4FFOp
         amDTbxPtPqhvrC2JC/ZKxQJRP9G1DlTINoiZs2eHIySHByhAkvmXtKn9+Qq669CbDVfy
         kAxx5jpZjCn+HNBvq2Tb4xfWnedEhXu3cW4PiLF9p4W+F8GZmYWSb/QWwSKUiQ3fDgKj
         KMraaCtFQTuR6W05MeP6C3M8IODyMVJiLipeyl6r63zAL4TdGQrJWYk9kL1dhF90Qff6
         JewYQiQ45UPcaI9pPQ4+Hh3H4gcpBBoe9tkQGVEKPNzeymcwqS2oP57hWPjE4/bd3G6S
         T7NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967369; x=1798572169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+1uF3T1V2AqXAUd8h2ZqsDJCMVA4qYKXRGf8s3qZzo=;
        b=PRVd1NNnpi4V2J3Z8I71Ks3oiV97weU/1J9svLqGW+S2yx3ouIzPR4it+jDPOlgoNn
         EzgaoKTNAwM7xiyrvHqxh3MRPHr+GIl4UGJfU7+IjrhNr/7d91hOu/+X1aNWw75dQFnC
         edUDt5kwzRj1StK5MLwHuYUESqMIpKGu719fWqTC/P85SBSraFtUvXJyDhwFWL+TRbYX
         Wzotv0Vqd022qFUnbEJyYaib4kkINztNHCRLXHXxfDdvsF0sfkFX8+thd0buWp241WL0
         stcANcnJ3s50rxLyi5rJBHB2AT/bheg3MvznBtJt0hIxP30nIQ4w6Gy1V04ubpng5nXd
         vnwQ==
X-Forwarded-Encrypted: i=1; AL+hErGShSXevQx//yYagXhWkhNjUNB12U0JEujOY9Ko8NPbcBuEGPbKvmZOkxYd0cmbxLUpI3ih5FI=@lists.infradead.org
X-Gm-Message-State: AB4q+uEWUcnSSoP0u11e3xYaRX44Tvk9Fcd5NAcPEnKLgDc1DVxZFfa4
	yaXylLQuMfj8hcWgal+RJ+QN2UcRGLfY7c0TW+OtPCcpKwVzl8DP6T+CDn0vd5usVg==
X-Gm-Gg: AZFdTZfMeKKKWeGnQLtHsOv1FalLhZ3oZilF1Eh9DAOb71ge5ED3tdtX3HgC6RmmHds
	eq0nA0jK2YqTSFo3ynBkOku6ngE2hneYBZVRilxHkeGI9iOJWBv6l7i8cSFLwUvrYpgTDBSV8rb
	rrPfnnnLqZo0SBuS3w+wLXUoI6nXCUbttRLpSY69G626cQ/G+PXozT85hY1x26pZt+Wg9E69BJQ
	UhdAHSNGtx5IXLUZCpUbmh9QSAxsFJlpCbZOagF4rODXWXpzAQavchQpGoKbJLrzbzKgLQYUhcf
	mN8FIxDm+roij5WLdV2lNZcyFk0dQIX5U+fNChStJYbrbhE9qsgDzPahQAEL7zBzj9sqkAtn35b
	mZAlKHRGrTXD9jFMt+z70mORH8Vv6EOIn1seBqlL5m8Ix+wmArc+/VqwUV+38DShOzptCHq6/5L
	0uB4C4qFOukTyAt0MAHQ0aaKg2FC8HrA9rLU6yCsLZq+bPs6zNP9ww+ckht68So8EmCz4bDft1b
	5Rs+jwcvbAppWxasROltLFGjxWz9pVf48zz1j3O/NvGeL9Iu3WlHUYpynXEl3uoczz1kt87EN8b
	PHyuN1txfYztAbIfdeHyarSVSpE8iKrBsB2qi5261b5F3POQVQzU0u1Ra6/KugpJkDRXUUWvFn2
	EstxjwSJtbaLyAj1446/HX0M06on2zUEDot3Fu3vyR1rW2Q7Fw0rI2FsuoZYb98k10w3U/fIIo2
	jltc4wDNlhdUxPEUJGx/EcVwChbju7QgXDz5P87j/Vns7ELT/Qv9YC3+24i/IIPuKiKFtkPFB9Q
	TJDtvpd6/9OJMgHkflU4NEU4iIc7C/GSzuN8tV4vJJq2wU2zjNlZrZm6g0PdVkhYspBSzm69JHS
	2RuMxA0ND2buq294xikz/KbX/jO4ehE=
X-Received: by 2002:a17:907:3e83:b0:c56:8917:e372 with SMTP id a640c23a62f3a-c59ea5fd551mr226334466b.3.1797967369156;
        Tue, 22 Dec 2026 11:22:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm272828966b.50.2026.12.22.11.22.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:22:48 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH wireless-next v3 1/3] wifi: mac80211: count the segments of a received GSO frame
Date: Tue, 22 Dec 2026 20:22:43 +0100
Message-ID: <20261222192245.297995-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222192245.297995-1-julius@bairaktaris.de>
References: <20261222192245.297995-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_112251_160559_349EB64D 
X-CRM114-Status: GOOD (  12.37  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A driver with RX decap offload can merge consecutive TCP segments of a
station into one GSO frame, as GRO does later in the stack. mac80211
counts it as one packet and misses the headers of the merged segments,
so the counters of the station and of the netdev come out too low.

Count the segments and their headers.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/mac80211/rx.c | 40 +++++++++++++++++++++++++++++++++++-----
 1 file changed, 35 insertions(+), 5 deletions(-)

diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index fb65a87b63cdb..6201471f864ce 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -19,6 +19,7 @@
 #include <linux/export.h>
 #include <linux/kcov.h>
 #include <linux/bitops.h>
+#include <linux/tcp.h>
 #include <kunit/visibility.h>
 #include <net/mac80211.h>
 #include <net/ieee80211_radiotap.h>
@@ -4946,6 +4947,28 @@ void ieee80211_check_fast_rx_iface(struct ieee80211_sub_if_data *sdata)
 	__ieee80211_check_fast_rx_iface(sdata);
 }
 
+/* @extra: bytes of the headers that merging the segments removed */
+static unsigned int ieee80211_rx_8023_segs(struct sk_buff *skb,
+					   unsigned int *extra)
+{
+	unsigned int segs, hdrlen;
+
+	*extra = 0;
+	if (!skb_is_gso(skb) || !skb_is_gso_tcp(skb) ||
+	    !skb_transport_header_was_set(skb))
+		return 1;
+
+	hdrlen = skb_transport_offset(skb) + sizeof(struct tcphdr);
+	if (skb_headlen(skb) < hdrlen)
+		return 1;
+
+	segs = max_t(unsigned int, skb_shinfo(skb)->gso_segs, 1);
+	hdrlen += tcp_hdrlen(skb) - sizeof(struct tcphdr);
+	*extra = (segs - 1) * hdrlen;
+
+	return segs;
+}
+
 static void ieee80211_rx_8023(struct ieee80211_rx_data *rx,
 			      struct ieee80211_fast_rx *fast_rx,
 			      int orig_len)
@@ -4956,6 +4979,8 @@ static void ieee80211_rx_8023(struct ieee80211_rx_data *rx,
 	struct sk_buff *skb = rx->skb;
 	void *sa = skb->data + ETH_ALEN;
 	void *da = skb->data;
+	struct pcpu_sw_netstats *tstats;
+	unsigned int segs, extra;
 
 	if (WARN_ON_ONCE(!link_sta)) {
 		dev_kfree_skb(rx->skb);
@@ -4995,12 +5020,17 @@ static void ieee80211_rx_8023(struct ieee80211_rx_data *rx,
 	stats->last_rx = jiffies;
 	stats->last_rate = sta_stats_encode_rate(status);
 
-	stats->fragments++;
-	stats->packets++;
+	segs = ieee80211_rx_8023_segs(skb, &extra);
+	stats->fragments += segs;
+	stats->packets += segs;
 
 	skb->dev = fast_rx->dev;
 
-	dev_sw_netstats_rx_add(fast_rx->dev, skb->len);
+	tstats = this_cpu_ptr(fast_rx->dev->tstats);
+	u64_stats_update_begin(&tstats->syncp);
+	u64_stats_add(&tstats->rx_packets, segs);
+	u64_stats_add(&tstats->rx_bytes, skb->len + extra);
+	u64_stats_update_end(&tstats->syncp);
 
 	/* The seqno index has the same property as needed
 	 * for the rx_msdu field, i.e. it is IEEE80211_NUM_TIDS
@@ -5008,8 +5038,8 @@ static void ieee80211_rx_8023(struct ieee80211_rx_data *rx,
 	 * frame, so count MSDUs.
 	 */
 	u64_stats_update_begin(&stats->syncp);
-	u64_stats_inc(&stats->msdu[rx->seqno_idx]);
-	u64_stats_add(&stats->bytes, orig_len);
+	u64_stats_add(&stats->msdu[rx->seqno_idx], segs);
+	u64_stats_add(&stats->bytes, orig_len + extra);
 	u64_stats_update_end(&stats->syncp);
 
 	if (fast_rx->internal_forward) {
-- 
2.53.0


