Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DD8606A31A
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 19:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ntoQWb0N;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lU+64J/s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=N5QW+bvmvIpy/odVZaoRouLCXvkds8CRyvObMvF5BG0=; b=ntoQWb0NNouKeJ
	nBHpnF7bzG8l3X/pHR6j7QUO+5XVEDsBBPWxHWw3M7b+hqiGABYsITfETV57D8t3sCN4V6v1v11Mj
	XZen2xcvJMoh9Cr7yKB6OVhruVuCPLw5TKw2uSVbAYR0HKKkbQFnSO5zn2mTu8qVOSd+veVTdTXtX
	MyHRNPYlkSh8iOa7nkCARB2MKZiqdczX+cnwSuH7UFU59zxljOtj34XGB71Vd/SNwFofMoNjoLigx
	F2AzKOOocUW5ko13d3KEGS5ba+idIAsPMKwKF/T/X0A0Y4OO28L0CMfqSJmhY8LFan/n+GPtLkdbC
	aqFhBa1uJ+xo5X6BtsRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Rd-0000000BM2X-25LN;
	Tue, 22 Dec 2026 19:22:45 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Rb-0000000BLzc-0bUE
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 19:22:44 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so1292211a12.0
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 11:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797967361; x=1798572161; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N5QW+bvmvIpy/odVZaoRouLCXvkds8CRyvObMvF5BG0=;
        b=lU+64J/sWNNJTdLdRpxF2gxl+05X6rw1wSBzwEM+dQ23AjhLuH0U2WScNwvWkIaNmQ
         rVwiwc0MrnbOWFnA57aZiGn4sui0yMUCBAvhh+Un7EJfzt1bRnx1Ks/HFCTI7lluml72
         6Jos0oD3HdRpKvKMINAUCnkwGEpYUt4UNq3q9fy8nfgMKBEW2FMfY/j+886FdGL2Dc6m
         mObjFBZPSqmGVoQtwidOB9buRnWlNu1NJiXZsL+c9TD5nk+B+eTWMoBb8VpMaSJmf3M5
         z8aH9sb9oT3E+ckc7eugThuEdHioqArgsD6K7zEf+rx/Ua6ZmkPq+Y/7G22j9p8mb1gX
         3wEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967361; x=1798572161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N5QW+bvmvIpy/odVZaoRouLCXvkds8CRyvObMvF5BG0=;
        b=kfV0mKNPWZXKNvemkfCX6FiV4cuTv7vFuQU8xMPJVLyrMT7Gg5w7+UqN9Q5UvwFPdG
         VlVOSUYW77cdUlb4yUMq8P0nxiF/34+g4L2sxbNGcg4RjMJn9p+oFRIY32R3VZ0d4rzo
         SoxoOhnsKGPtR3bY7ZlgMTfFEMI5FVuHj8+mcz7izhWb32zBSSAeewjwC0KR/NGQ99JO
         9+B/OQIksXgDmhR9E+J/8NgSuH4IPiVahugmpbPz0cKCleKsQpWnbH9Q003kWwqRRX2W
         CNReWjNm93fw3PoSViUfVAmHU3891w7ibERGpKRPqVDIc/60zQlmxMY25AeAGDbqMLFn
         +K1g==
X-Forwarded-Encrypted: i=1; AL+hErFdJj/qUW9jsAB/w7ly3LssLKBz8f7RaguSStU9vT4n/nZuLZhAD6UMJeStUAl6UJNIWyqWCzU=@lists.infradead.org
X-Gm-Message-State: AB4q+uGhQbMwjwVNSO3G9hs+Zk3JYEqqUj0k1ovwvxNaz3fsfTb5uiq/
	1iKrXsZ+e8TbLKEnAFP1X1W0hAqvCU5f+xD43Oh35WlmDuSU4hbt693j2tjy2W6FdQ==
X-Gm-Gg: AZFdTZc8CKscUQHz6kbCLiP7mihaIOpqiYen8NPmoK9l0EWBt97344HmoE2+ZoaXKMJ
	/5rmpnchaCWfl1xfTdqez/eaNyJwCrs73f2l1+ZPSlEc/IMoxZAa0u8d4ZZXWkHc/ORrPrKDuaG
	ui8Fma6YtFig1ojEhRdcC0fdDu+EClA7M2fAE+kW25C9MYnzLTEChkym11goGFc0LtzjuROgcsv
	W7PbrOal9qtWZ1C/g7kvOhMXH8dTsaBmv9h6TUghGG+/ZEHCPnjvLHeuH0vFvsFCIVWw9zfDQzK
	C/AZmerV8nLQsstlConEyH8W3ZJ0mxliJr87AXmfHUF50YAHHVGwDaECDdzQVrcLdaq6AX1vLLH
	zWdR05FVaLmEhSoGl4P3zurLJsrGeS86CACv4sY3deDcmo9txYGQmAMqg98t060VgUrv8I0faLb
	I41aHIDj46cca+qEbQ0lgvmStrv0HmDMcahvrTOkjrbk3SjCTlMh8wqf4xHDS3HLbnZPYQ1NenC
	k6NY4CKlKwh7TJAM6rg5PGEs329+n0b8ggeB9Ri+Rv4eNGWS0TVECACvSluTwERDoXvyrJ3x82s
	fdlIO5QBE3bmb6OEwor+Gi+vreLVs2PLIe4iVnsWAqxjbNpcwVOTGBLbwEhEmkXQJVYM2fB8gAH
	Sxwct4OawZ5XDitEZxiBdeYvsqEdJabf8FK82/3PedXNJsjDlGlwdgepJJsW6dfEf2iURT5llFT
	wxCwS2TQHQjUJ+r7hBXsXssz5XIwq4nSoOJwrsQNK2L4XxnwodIGFerMWt4HrftiFbhGT/7Xjnf
	tspfs0RUx2I405kyRfYN3byX+atCQSIkXNo1/h71wwnF0mC/Y5dFCKl7+9O9csIDY0PhbpCKV0C
	HesWuNZvQC9t22QQiTJw/d7AZek+s4I=
X-Received: by 2002:a05:6402:3511:b0:6d3:d8b9:f92a with SMTP id 4fb4d7f45d1cf-6d3d8ba0130mr913722a12.37.1797967361352;
        Tue, 22 Dec 2026 11:22:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cecdb3195fsm2894341a12.2.2026.12.22.11.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:22:40 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH wireless-next v3 3/3] wifi: mac80211: let drivers look up the RX netdev of a station
Date: Tue, 22 Dec 2026 20:22:35 +0100
Message-ID: <20261222192235.294999-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222192235.294999-1-julius@bairaktaris.de>
References: <20261222192235.294999-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_112243_201891_FCCFB8A6 
X-CRM114-Status: GOOD (  11.52  )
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

A driver that merges received TCP segments has to follow the GRO settings
of the netdev the frames end up on. For a station on an AP_VLAN that is
not the netdev of the vif, and only mac80211 knows it.

Add ieee80211_sta_rx_netdev().

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 include/net/mac80211.h | 13 +++++++++++++
 net/mac80211/rx.c      |  9 +++++++++
 2 files changed, 22 insertions(+)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index a825801fda50e..5fd59a9105aa4 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -5484,6 +5484,19 @@ void ieee80211_rx_napi(struct ieee80211_hw *hw,
 		       struct ieee80211_link_sta *link_sta,
 		       struct sk_buff *skb, struct napi_struct *napi);
 
+/**
+ * ieee80211_sta_rx_netdev - the netdev the 802.3 frames of a station reach
+ * @sta: the station
+ *
+ * This is the AP_VLAN interface of the station if it is on one. Drivers that
+ * merge received frames look up the GRO settings there.
+ *
+ * Must be called under RCU.
+ *
+ * Return: the netdev, or %NULL if frames of @sta cannot take the 802.3 path
+ */
+struct net_device *ieee80211_sta_rx_netdev(struct ieee80211_sta *sta);
+
 /**
  * ieee80211_rx - receive frame
  *
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index 4ce44127e6f8a..c32f5c814757b 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5335,6 +5335,15 @@ static bool ieee80211_prepare_and_rx_handle(struct ieee80211_rx_data *rx,
 	return true;
 }
 
+struct net_device *ieee80211_sta_rx_netdev(struct ieee80211_sta *pubsta)
+{
+	struct sta_info *sta = container_of(pubsta, struct sta_info, sta);
+	struct ieee80211_fast_rx *fast_rx = rcu_dereference(sta->fast_rx);
+
+	return fast_rx ? fast_rx->dev : NULL;
+}
+EXPORT_SYMBOL(ieee80211_sta_rx_netdev);
+
 static void __ieee80211_rx_handle_8023(struct ieee80211_hw *hw,
 				       struct ieee80211_link_sta *link_pubsta,
 				       struct sk_buff *skb,
-- 
2.53.0


