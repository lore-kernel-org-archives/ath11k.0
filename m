Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47517606A684
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 19:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3eyK5kbu;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mQa/O7AN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UnOTHkmcHLlGy4YzZkdR84sY793HH2ae9R/VOmlB1zc=; b=3eyK5kbuR81l6n
	YKehyLa8ppmZsRMsYXzax886027Hi5U/Xw3YicIYYuOAAMeViY3GCJH84tvvleKE7kwwkqqYdQjy7
	eYXM34laQmhy8Q6rLJwKBtkYy5+AsS1GAWRXEIJd7xkbHitvfgGuzb9vzg743hIdLrhuBeVNpCaPl
	gJtqPVphX4yeRLQA7RMyBsET1AtLUKI7sZ8yzeZ/Ogt5rScgbTnW5kS7acx0tdkCgISAfm9eijGke
	XsM24Qz/ZNKfy9aMJSwy5+jXcugKG0n9+soTUgna/lMVno8UiReKtfdv+C5MOz9fLvInWZFM9rcjQ
	un3HDFD64levhLaWXpYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Rm-0000000BMBw-3WeO;
	Tue, 22 Dec 2026 19:22:54 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Rk-0000000BM64-1LVB
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 19:22:53 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c559e9bf774so154419866b.2
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 11:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797967370; x=1798572170; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UnOTHkmcHLlGy4YzZkdR84sY793HH2ae9R/VOmlB1zc=;
        b=mQa/O7AN987AMXQS9rx1NjJdU3wFbYMx2rPjeQQYoS/TP1Lu+RBxdt+K0DkWLKrk8B
         otu4g51/OFGmM6LGUO284vtIU939lUyXGhH7pK2ltI/y90h5WsD1oyUu+1++2CRfso8Q
         ZSaORuPScjVpsUlDY6P3cGIQpdAm8/EQjP5R8nR25JMzuLpqOYgcYka5g4oqsEOOzi3t
         58AEEPFIL0rUyeA1teZJnVokYlrQqKnLYNqocz8fNa7UdepLH9l/Oxgec5VSBPoba0C/
         SkhkVAF87N6hmCa3SOXG9INnhNdGVAGvpj13uEhYOONMBZnhIEaq+3EnEf83U/B/8tfy
         4BYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967370; x=1798572170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UnOTHkmcHLlGy4YzZkdR84sY793HH2ae9R/VOmlB1zc=;
        b=MEMoB1Ep7QFh0frLwV0FiCX9efGA/T3l2J68OYi5uAuSt3f+y1Vy7BtaLrFFJPv5/d
         CFyEGCrCE+aI3bk6oHr8kDkIhB6S3Z8e78v0H4VvRbCqT0B3ch9AZGbjMaeakNJsdItc
         uCm8BzTP91+g3ytWXFpUNAgYZaVyNG9sTCbgWkUpoON/LEVWGHKFjkTpxwgswvrXO91A
         8ns4gNySce4roA6X6ZaDQbdQUzLGySYFfyFHoNN/q4Pf69QDlFn2kQXqdH1IVw461CAl
         zItPVSrd3dGZAbNo1t59jOTrwSXEU+Gx2mFqVjxfecQQ3cHcIlBdiEFGYMyu4o9yHHfk
         r59A==
X-Forwarded-Encrypted: i=1; AL+hErHoZJyaAWhQOCYjSk6IlvK+ZuNZoG79U+HRbfwijCR74g46gT2fTpOXzPo8xaVHeYVW+FrHHjI=@lists.infradead.org
X-Gm-Message-State: AB4q+uFP34JtDewgH5W0LABMnybyzeRvNU8FJPWh/cNYobCUr+6OZc0e
	7Wv1pFj1thswxNec3HGFgsrgS0+8ZBXFS9kHEr/y5OSeXqTg6vxU/gJhCtdJtXwh91RB1VvZq9/
	CR0g2Mg==
X-Gm-Gg: AZFdTZfSedFp87IZzCZYzCSXHKpP92xoBF5dD3EFAnqeawkQmvL/KKV8L6jsDU59Z5P
	YIFFz3Ow8XWsjsgPc4941dlfc6tKsjgFF84tiV+Ni44idztw/yWDe0Anf6CXLUGOAkEZKV2D/dU
	ufiST3IrTEMOEmFuR7WhPkinoKq8xlLMXuEA/tBiaoVFZ6H4vG1pz7+snA985NAfqedQxw09oo1
	A+KJv6vX8kZW/uRCtxB/fI9IhqXIYyM74bebbWUt7db9sYUYTz2lYpwWqY2tIrdaBSt/NBK4oAv
	bvHZGpUl0G+6ZbcsIflWKHzrAoRsoFY4sZSH8WIlJGxnJidpkDLBTxCJ+h/5/ZU2hBeLTEhpj1g
	YTZ/D5xqOwVi7MHx3fGrEnyXXxyv1oYVKAD/EY8QVPJpmR/jjPqJCSt24c0kgOcf2MpQIu4dRae
	lB0quW6MBNB8wXyK5l/RdKNNpa0oE+dP7XR6evwnO5zINRzM2Vn6hreQ5fCLt7lyZoBbw3W3i1S
	ydCoum+xq5jGZBhJ9E8J7TIgusUwT5Uo0nfFQ03B+PqWpV+JHkaHlnf0kJOjT/sbjPvoJwo6bjq
	Tdr21Jtk3CQNjp26o6iyJhpdmDnII3ysHWL7XnG5O20tkbmU37UBU66Qlk4dRkTm2DjAlaZh0Eh
	x2DblbwVEH3kBKPKgQwdhwBH1emldXRRDMjoXkGRoxs0Ma1eq9QlyzoU/LgFSRGh/8IIGk145EK
	md1nslYEpI9G8U10oIsB8s4Kxlcg7T1t85N/zacQ1hCZLpnxfFW3q9FAdALHZryW4HpigSa7LqL
	roXVYVTiXcKi9+JXnilO9C01934Tv+cjdoQybUXiABsz3wMI+07ACH2Sh8GH0cbCnVsCFWBGaJ0
	PkQIUl9aymhf3LCg+lsKRRzvRvLvKFM=
X-Received: by 2002:a17:906:c142:b0:c55:854a:55a7 with SMTP id a640c23a62f3a-c59ea7d3ba5mr255987766b.10.1797967369821;
        Tue, 22 Dec 2026 11:22:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm272828966b.50.2026.12.22.11.22.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:22:49 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH wireless-next v3 2/3] wifi: mac80211: keep the headers of a GSO frame between stations
Date: Tue, 22 Dec 2026 20:22:44 +0100
Message-ID: <20261222192245.297995-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222192245.297995-1-julius@bairaktaris.de>
References: <20261222192245.297995-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_112252_369170_6C9D12CA 
X-CRM114-Status: GOOD (  12.12  )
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

A received 802.3 frame for another station of the same interface is sent
out again with ETH_P_802_3 as the protocol and the network header on the
MAC header. A GSO frame cannot be segmented like that and is dropped.

Leave the protocol of the frame and its network header in place then.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/mac80211/rx.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index 6201471f864ce..4ce44127e6f8a 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5059,9 +5059,15 @@ static void ieee80211_rx_8023(struct ieee80211_rx_data *rx,
 			 * reclassifying the frame (see cfg80211_classify8021d).
 			 */
 			xmit_skb->priority += 256;
-			xmit_skb->protocol = htons(ETH_P_802_3);
-			skb_reset_network_header(xmit_skb);
 			skb_reset_mac_header(xmit_skb);
+			if (skb_is_gso(xmit_skb)) {
+				/* needed to segment it */
+				xmit_skb->protocol = eth_hdr(xmit_skb)->h_proto;
+				skb_set_network_header(xmit_skb, ETH_HLEN);
+			} else {
+				xmit_skb->protocol = htons(ETH_P_802_3);
+				skb_reset_network_header(xmit_skb);
+			}
 			dev_queue_xmit(xmit_skb);
 		}
 
-- 
2.53.0


