Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E776606A322
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 21:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lNJTTZGh;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ypex9Zhx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Pw86/vdno8z3VQMSnW/wrEiLMl2o6hJO//CsuKIuRW8=; b=lNJTTZGhrqb4c6
	9q25uzMIir4emzF8rN+15BhiXRvmLk677G4JKarI93M/kL/QzXDTcLEg9C/504SB60m/hY7BYeomT
	YLWzoN7eCIoyQWXVlRUyCTbFUtSTuryUL4QuSEw9KRvoWIsVA2RR0GQbSdRXwG9HTe3lX+WQB5Soa
	pl9I7MHdd8fkxXw3wqoY1pvRdKLhYbQJFlHLXuX/oEVYH8DYwpGPJFk4h77selJ/xUnFaNhiLO/GC
	cvyVXZfIBQc+IBP6vRjLS0n+QMUMrbIsDz89IPIQXFOi1p7y/pkJol04JT3KCo1+IPwH8eLRmPd2N
	6I6LWrpxref9lS5woiBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsi-000000045vr-1oTH;
	Sun, 06 Dec 2026 21:34:52 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsa-000000045cK-3WH0
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 21:34:47 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so3390595a12.0
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 13:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592883; x=1797197683; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pw86/vdno8z3VQMSnW/wrEiLMl2o6hJO//CsuKIuRW8=;
        b=Ypex9ZhxCcbYe9jCYca7RLUCHpW6jC1uJlq9H/8m9QmmW1HNVXW9xJJgMVcE6ClyX5
         imv1QCL2zhMvFGYAlrR02xcTEGx3eRZbO1sQW9LTI7BTMG8RwknvcD82CwNyOK1D4vu5
         dWL/CJX7MMFEAHZO1x4jg+H2vH2dDMQtEylILteNUdenFQehM1BZbZoHjJPRz6kzjQyP
         SbSo61C4Yy4YasYkvVficWYoowy0uFYVw++RsCBBCo7GDV5lbJUCLyjztSmwWxKWtlU4
         VIIsSYcgEUr7CIWFZ0cnQpAu7dphYOSol82UMEKaaCU+dSfPcipkbQJZhJeCPr9qD+4s
         bXww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592883; x=1797197683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pw86/vdno8z3VQMSnW/wrEiLMl2o6hJO//CsuKIuRW8=;
        b=kAdplrwuFMaQcn/0ouk4noJji1EuSYKFF2ZU0YgIFte8DcNYF6KLCuvBpu6Ey+a4lB
         Ide7alHXYtHYgPHFUn6HvCq1Qm0HMNPl7jzRRSlBDuQzx/L9kr25OmDzRgtczuHIpbFH
         eMBSSBZc2cEHkIrEoI9UMmsZ8hfDQv6tM5VnnF1V03NybanqqSuVBVKtlSx3xFYkrNDn
         o3SGyNKH+A2ZkVWFgZyGKHG8lcZv2BR3fq/TKZwnDi9VbYcd6zUmiDuvKgg4Dx2si03h
         ZfnueCJ0RDP3sNM/f4UW59lyXlY5MK/5CNyjjIVSNKOpjSPDpyiRFPcHNCi3TqC9KC4I
         JwTQ==
X-Forwarded-Encrypted: i=1; AL+hErGWr6aS/IBELcZtKDKbuyEWYt7a4Rg4spW7XWPCTjVG042pnnN4Mi/yATPRCW7mYtLF3BTRxLk=@lists.infradead.org
X-Gm-Message-State: AB4q+uH+zbDF9/ZgCP1kQBM+3Y1HU6W+mJN5+/0cGIL3fa0l0iJpO1mv
	Wc5j7cpS4CatlKYkDQiPF0mmCjgH/7yt5LemjoxxMcz94c+GxguU8WimTgVIwx+wnA==
X-Gm-Gg: AZFdTZdtMBb9E94/suVrbyAIMHEGZ31FY1bzz/9vKxr6VKMQMrfk6SDeqCHnJ2HYqSx
	Z8/wQWzrWyyhPUxFhFva0M5+SEanf1ed5B9tqFMnVar2UaS3+iUu9genXtJerDPZzCyRetMYekm
	Nd1TTKtxQwi3V+eDS6kAyOTnBBuRHtf/r601mCReqHdCnYWb6DsRlDjE6360lD6umgvEh9sjJby
	QGSvXyFgKGPjo451700zSA5DFUrlZCsv4KhwQs4ogYoswsqo4DwObBVFKTRIDxOr99q5iblp6ST
	o5lIQgKlxIW2+Hr7hzdzO5/uP0Q9ybg+RfQ0bCwPoLAx3YII3ayNwdO+7bZ4PDCQT4WC2gbTBNd
	f0Jvwvpycwjq2QGhdUnGG+E1ANmOpDBKSiYdcD/uH1hOho6Wkj2yg9/NRZWvhxRYNVrW0DMHPhX
	ku2GQ0f+GaLSsc3sVMieXjFg6ba8Cseo8ALhjuYj86pk0wiorQHiAQ6piPDs+MiJE2OgLDF65Tp
	V495cAUMw1/onvkJ3Do8GPTpw8zNviiU3ISehJ+sqXFe6UMxRE9r1p9+MhaS4GvpUJikZEk4gdX
	XCxUa2gYxeE2MqK/5YHQGEGsCEU9RRhN5kvWiuoAM55IN8HQfQ+iQYWD+Ecvdyf5pdq0XmUtSTs
	Bx92BYub8erLDXs0szaydfT+5Tf8Y9bkHxWGsR8001Sl2ThRbGdgFnGKJpN9z1DyEMxdd+dcSVP
	Qd8hRt5uwN+u2F/d4fJ+hr46sw4PFmtEkf2gj/Or/XXRVn4Iym4yQPv6qBM2DWdMj13S5oo6SsH
	5GKHsMpBpP91x2PhW/ttZmfmzVXpShP7YoNzJmTdhGFYN3cDH/T1Wr/bEJW5ut/IyH1kH1Jm0CF
	9IA0hkyOqlLkAD/vrrl9h0ZsGu9VXkJkXKcoT2RUt58o
X-Received: by 2002:a05:6402:1d4d:b0:6bb:7b26:d01a with SMTP id 4fb4d7f45d1cf-6bcc0c58c2emr4498484a12.11.1796592882793;
        Sun, 06 Dec 2026 13:34:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 6/8] wifi: mac80211: take the TID of an 802.3 frame from the driver
Date: Sun,  6 Dec 2026 22:34:31 +0100
Message-ID: <20261206213433.2093409-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206213433.2093409-1-julius@bairaktaris.de>
References: <20261206213433.2093409-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_133444_894952_C96E0ACC 
X-CRM114-Status: GOOD (  13.84  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__ieee80211_rx_handle_8023() clears struct ieee80211_rx_data and never
sets seqno_idx, so ieee80211_rx_8023() counts every frame received with
RX_FLAG_8023 in rx_stats.msdu[0], whatever its TID. The native path
takes the TID from the QoS header, which an 802.3 frame no longer has.

Add a tid field to struct ieee80211_rx_status for the driver to fill,
and use it as seqno_idx on the 802.3 path. A driver that does not set it
leaves it 0, which counts the frame on TID 0 as before.

Fixes: 80a915ec4427 ("mac80211: add rx decapsulation offload support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- No change.

v2:
- No change.

 include/net/mac80211.h | 4 ++++
 net/mac80211/rx.c      | 3 +++
 2 files changed, 7 insertions(+)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index 32c1e68e33d7d..969d96d0bbef9 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -1770,6 +1770,9 @@ enum mac80211_rx_encoding {
  * @ampdu_reference: A-MPDU reference number, must be a different value for
  *	each A-MPDU but the same for each subframe within one A-MPDU
  * @zero_length_psdu_type: radiotap type of the 0-length PSDU
+ * @tid: the TID of a frame received in 802.3 format (%RX_FLAG_8023), or
+ *	%IEEE80211_NUM_TIDS if it has none; counts the frame in the per-TID
+ *	statistics of its station. Not read for other frames.
  * @link_id: id of the link used to receive the packet. Set and used by
  *	mac80211 internally, it uses @freq set by the driver to identify the
  *	correct link per vif. Set to %IEEE80211_LINK_UNSPECIFIED for non-MLD
@@ -1813,6 +1816,7 @@ struct ieee80211_rx_status {
 	u8 chains;
 	s8 chain_signal[IEEE80211_MAX_CHAINS];
 	u8 zero_length_psdu_type;
+	u8 tid;
 	u8 link_id:4;
 };
 
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index a2356cd176914..9fabc9b5a9769 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5303,6 +5303,7 @@ static void __ieee80211_rx_handle_8023(struct ieee80211_hw *hw,
 				       struct sk_buff *skb,
 				       struct list_head *list)
 {
+	struct ieee80211_rx_status *status = IEEE80211_SKB_RXCB(skb);
 	struct ieee80211_local *local = hw_to_local(hw);
 	struct ieee80211_fast_rx *fast_rx;
 	struct ieee80211_rx_data rx;
@@ -5313,6 +5314,8 @@ static void __ieee80211_rx_handle_8023(struct ieee80211_hw *hw,
 	rx.skb = skb;
 	rx.local = local;
 	rx.list = list;
+	/* the MSDU count of the station is kept per TID */
+	rx.seqno_idx = min_t(u8, status->tid, IEEE80211_NUM_TIDS);
 
 	I802_DEBUG_INC(local->dot11ReceivedFragmentCount);
 
-- 
2.53.0


