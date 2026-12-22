Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B3A606A31A
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 19:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1yeSYDZg;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KL0RMmtF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UnOTHkmcHLlGy4YzZkdR84sY793HH2ae9R/VOmlB1zc=; b=1yeSYDZgyfYSzO
	U9CBSVdRP/F9cWif0V7i1D6ht4zBBj1X0ykyfDpr9KS7+znTHTsR9pIckoHs2V6R/aobQLLkzM7Bq
	N6d3suYaWCdR2p5EldfFzItqmYZ5KIf7jiOdBTX3LXOvB04d4+z+W3P00HKvFd9TcYuC2ypvwpr6N
	zxOnlQnGJ4PtzeO9ZVWGbQd8CxiIFaK5zOvb7q/3GIV0ywkv199pDhvByAqpIsBI7UG0ApB7m6AU0
	rneAk+V5c3QZ3tMXVZsOWaUYZmlCQcV6Q7nIv7s3HxfGnZzhTPc23zzC7L+I8e/h34wSfyNW14ERD
	94CN1cVdLKhJA9/Xuz3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Rc-0000000BM1S-1oVZ;
	Tue, 22 Dec 2026 19:22:44 +0000
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5RY-0000000BLyl-2s11
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 19:22:42 +0000
Received: by mail-ed1-x534.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso1226619a12.1
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 11:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797967359; x=1798572159; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UnOTHkmcHLlGy4YzZkdR84sY793HH2ae9R/VOmlB1zc=;
        b=KL0RMmtF0QAqum9bUA/ye29kNOp5gvzgFgJ8re+Rw+R/6vUGs6PPt9xdZUj6108U2N
         mLNMjN6gDBpZBPmGLzN9V69wKOww9lazD51otSi9mCp71L78BvSMygJsEx+22MwZ6OLx
         FAJdVq0hP36vV2Sf/V2yMrLFpV3ju2wWivWEACXFfyrZSPQWn2tGGKB2B0KW2frtiEpV
         E1a0vnY6adMbFYjrrWm7lDDF6vlKkFAB0/A71rLB8UcEPrCu1mfSMfO+TFiC0t5EncBR
         +MI4Hm8javqfXgI/u6shFeq6VFRjBGKJPQnlO9uxBOKucEvwlt8UTYo0N8ClM+PoJlce
         6jDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967359; x=1798572159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UnOTHkmcHLlGy4YzZkdR84sY793HH2ae9R/VOmlB1zc=;
        b=rjwhsS0Bq1ZtblO101ekrPlYl9+0A2V7PBxGU8M2l+xH4gynxBR1JstH6GZPu3mDJY
         kJQYEv1KlKvdT9qo5BFoEmI4ZigKix1ZWVi44aoqoFm6jjAx4smqxk9i9EdfkxMach9S
         Dh/DcOn72dABZSc8+6Z3CbRK6ilfTIIPbsmrLX2F5KoIm3fVhNYSDOPWLCcWa61eL/mb
         yKPYmyIb1M14xONImuQqog2YgTveA1vB8UfP2IkTvmH1g+w7PQzxE6lQWTWM4voNlZ0s
         EYqFPyYGWt2/vhxZzK/hf5MgUVaeuAkHNTwBXEElCVI5bKqiEktg5PSeoN1No/ElV6zd
         DXXw==
X-Forwarded-Encrypted: i=1; AL+hErHb/evVVz1UsJbE5J2JjE1zpC0PDdDa2JiVoatpFP1QMOmZPfz+6AipnTe3UQ8e2wJ8T2j6kiI=@lists.infradead.org
X-Gm-Message-State: AB4q+uFX46np1A3a2RBLlmtUHENLQKYJXBfCs0eXU2c35ZrSAlNY+C1l
	GbNHpMObh7iUSliM6P9Rk0osxzOSahMUCugHcodJHwjxyFSS069cxqBoNx6GNIbgtA==
X-Gm-Gg: AZFdTZdXwjczAlUo/qP4t204oCuLQeGlifv/YdAoCAgR00xGEs24DdsgwsBgrZCkoYM
	VRPV5FwtciTBMLs2aIDLwnIc2XtgSfnb0yzzthq9OUvPKlx/3CgHHj/O34n3pVwwP9IGjzyHSRJ
	0LiXz5qgQSjGM8TRmYUJH9A4sVfHc3FvYgxTpCLb7txy4uU/0g6GNBjelPUYB5JrQkdfxTUc7vS
	XGPieGLAmnnYk6LYqgEPQ1Y3GUa9F/BG04r/X1ckvqMRK16tOQva40Nn67s0552lgTAafpe7BAM
	XaUEbSCSKKhIncWvJMQ+dOvt2Pjzddzg1BldbbPTZNVxjFdY5tYY4ojGgaPbnf7igTth5ySWICN
	mQLX2EYfJRDT2DsIHTdXgObfpsq7oSc5iEy69PLUxh2Ni8AlUqXd7GD0AWB9mWQQha+FvfygNak
	cf2vkkUQyGPogbW3p0aXH4v9fSmjF1fY8bEPJifkXZREYdhLlBeF9u18qpw1JC0G7RCn+UkA6FT
	DHkwDDcSabYKzUQkLJiFCwckfCk/IzIYYf9+wcFfvoQ5NAYNzobOFMFsZsiLsTWMmpfJkj+7UA3
	1TE4m3+DAiTExupLtQm9IAbdr2HGPiDz9Q066nj1QNw5JA1fvA2gqsMTjMiNkqhrLmyt2HTksDH
	lq1H7SoLSFShuggHGpUHOkO4QpxLYRGO+ybE/EzKejCTqkFnqIqcFeJ7A6JG08/cqgnULN9PHju
	z8Vi4xDZlj9zUY0ixE1+LlOjHLSMAaq1x/1cbYPGttxUd2tpdmM9Td6D+ce36vxeiWDW/ekWPgi
	M30rmzwTnbjKpW4aQpm8CgF/yYzkKIFjvrELK0dvOv+7N4rJJeVpQ3a3flPUYQ/8X1timCp6UgG
	xFQthMiC1lE8wlmWtIi1sOyXxKQieNM=
X-Received: by 2002:a05:6402:4591:b0:6ba:38c1:57ea with SMTP id 4fb4d7f45d1cf-6d2ff4f0202mr1911744a12.13.1797967358779;
        Tue, 22 Dec 2026 11:22:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cecdb3195fsm2894341a12.2.2026.12.22.11.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:22:38 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH wireless-next v3 2/3] wifi: mac80211: keep the headers of a GSO frame between stations
Date: Tue, 22 Dec 2026 20:22:34 +0100
Message-ID: <20261222192235.294999-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222192235.294999-1-julius@bairaktaris.de>
References: <20261222192235.294999-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_112240_730395_5115DC9E 
X-CRM114-Status: GOOD (  12.02  )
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


