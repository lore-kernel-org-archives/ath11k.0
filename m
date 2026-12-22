Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65577606A336
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 19:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m50DOzEI;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=b+kh1I7l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v+1uF3T1V2AqXAUd8h2ZqsDJCMVA4qYKXRGf8s3qZzo=; b=m50DOzEIpiBR57
	fgBD3/qrTRdNz7AsOsATFKvr29LLmQOyNe9gerjQf6rPYMbSM/SDVTFc0YAAmU9ZOjtOs0pJzzXyB
	agZ5tnTKn+Ryjh98W8MflCvkh50sp1CUQXA74mnDBARi8goyaVaWY/m0UFRmLhkMy6SOLJDsEgdPc
	3BCHU+fJwNDzq52vdA+e3OlnlAUhm7ka3CHFQbsOAaxgXnV9k6HuzOaCwDqRMPngE0qDUK5DKa29y
	pmeR+tB4W86zkqmODFMTAfGAygDmKN868XUkAARj98o4n30cmlVA2LIl6iU6ZrEYpqJ3+ne+1+WzM
	PbGt4LeO8dwdwrWWZ6JQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Ra-0000000BLzm-1Jtj;
	Tue, 22 Dec 2026 19:22:42 +0000
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5RY-0000000BLyj-02ct
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 19:22:41 +0000
Received: by mail-ed1-x532.google.com with SMTP id 4fb4d7f45d1cf-6cf7fdc7806so1132990a12.1
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 11:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797967358; x=1798572158; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+1uF3T1V2AqXAUd8h2ZqsDJCMVA4qYKXRGf8s3qZzo=;
        b=b+kh1I7l2+2Anff39+d1dXxP81uj4UMHYFEPMROCNanqGG1yvCYFLR0y8dNQc+TLvn
         OS+GATJEM4z4ztEwmazIXBge0gNShGsSQIB/ENIKkYQYqcnbfKVAklXGKfDRsnaCq5k3
         7IYBM49iqYJylDyt9pVsa4xjARXcBMpfJX2PFToDwqjDyLHukYPaIUSaERL3Y5oRg4/S
         floFAXU0hZT/FEXNPrN8hTgULXt7L37MI6p/fdzyaTcJPvZ9VsNEtWeYhhbA4xOhsoqp
         C0qQAwHH2V5x6AAMMLJH1oZR9COyJS98D88ojAr/Z3LY51zCaQS+CwJdiPFu1NPI7nH9
         46lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967358; x=1798572158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+1uF3T1V2AqXAUd8h2ZqsDJCMVA4qYKXRGf8s3qZzo=;
        b=hFk7p+cJmQ7Fm/MBeu8P+ySlwJKe/tGdfvLo8wHXPbLVGjga5q2Ql3nITvWza1bES5
         +m3jQ2w1aNhI4Q8h0X8x5lGbqu10vYMHPLE7aMektxGVeomhE5E6sp8UEAbECsO2VSKn
         qtx355Vne4AzABD7CF0MAuluALw005XFj2lZzS9TBEC8pLOcEx02YsZ00Pn38EDkk4NS
         nyI4lkJ+g6fnJJHM6rwAGZnf+gqP7KO7k0S6i791oBdV5CVpYDtTx6UC2P3f4OHuqFtS
         /Dnxu/3LY8Ko+LO70GYKTRMc4yoMirfBtbRJO+/lc/lRhHeJHBwO3P4xO3JySZfurQx5
         ZrPA==
X-Forwarded-Encrypted: i=1; AL+hErH8bsxEC9kJ9WWYtfxzQjFkTFIO9smANDL9BoqerfA8Lb7das/1s55ouVE6COGtskBHyLiL6fQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uEuxDh6tN+g7muOuxzm/HE1MYUGoBasIZusMVy0gat0fWoqPB2F
	iwker7+7lBvlhHx229txV4szO5VWfUfqnEQYhXz+BolSyW+avvAn1hH5l/mAmKieHQ==
X-Gm-Gg: AZFdTZdDrlro8gOJfft6smQhnwJgeXw0LMiOVksmPw+nsaUNNVklp5Yg+Ie62Hbznhs
	DvR3Fm+xLEmmfFzybDzLYAJK+v9Pkvmr3fDZP7VG6e1zBSLqmWj1xc422DrlUvLKn4zEMIYnaK+
	alnF7oWwz3wCkukpS+ZXdb+a9Th0JHWsmJGZrxKH0cBiySMZnaXej7JvMC7TlRKwCUAqocIQWpu
	rTlaJqipyPQU7CrWAicxmZhG1nptKQhYHWIq25d5HkQsVPp3/5eSN0gfFMK2q59CQKo/BPsLRkt
	m2X9KR/K3vxXNkiNC/H2tcuYhNVZYZ0OuwuRf4MB1Fw3FrcdkoSg7i8sQm9UpB4wQSfJroVg3Ys
	ymPedvxDQu++Vr6MKwf1fWr27ChWfSjTRysAQfZrf/1bQ9d3DhUtNrQ/1xJ9Fqrq9cSrJk4OjNF
	rULYpli9U+lpSk3xiPy8njW5SL3k32Q305jAqmQopRB+Cch8/Udj+JeZKLjwIKPMmCK40cgHKHo
	ztsbnttOnO3/7Py+YD4H4Cx78Z9iDEuklHyKOtoOLzkLlgH0Ao9QDAEsmQfrKU4P8TH0DMt9zBx
	O1ov1mQehrHZSdexLXrAkzLhOKUwSd4DhSAEOy+dKchYBfKtIvUVpMFO8i/UBWp3n3bq6odPrIv
	Cw5K/3WsMtsot2bvsvUg1PizkdhxARm+Q4CAdTY1+U6kMrluXNbvKBkt3j6BHdMpJ5bNn6SXoYK
	JCv4PDil1EZqUiO6xSe/8cknsT9T9K3ll6t4moGjeJdw8GxqKPHW7gJX23C/ujSzvHkueN+c9iy
	s3bWOrNvEBJPeEHIkW5dd+KsSNkHK+lLTkNZdXRLA2J/CEoj2PjRHeFJUgJOEvnS5hWglfTwE8N
	kn6mPztyyEDxl/HyhuzN/STVCU1WK8E=
X-Received: by 2002:a05:6402:1d53:b0:6ba:857e:ae8b with SMTP id 4fb4d7f45d1cf-6d30055977amr1940216a12.44.1797967358056;
        Tue, 22 Dec 2026 11:22:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cecdb3195fsm2894341a12.2.2026.12.22.11.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:22:37 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH wireless-next v3 1/3] wifi: mac80211: count the segments of a received GSO frame
Date: Tue, 22 Dec 2026 20:22:33 +0100
Message-ID: <20261222192235.294999-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222192235.294999-1-julius@bairaktaris.de>
References: <20261222192235.294999-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_112240_072011_7F8B4DE8 
X-CRM114-Status: GOOD (  12.00  )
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


