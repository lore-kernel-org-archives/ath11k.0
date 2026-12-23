Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A456D606A682
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f6Bv0QxP;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MAPcj/UI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aTsVgv7HLOxR1gMeCEzrNGXcqkqmmo9TpmKcomtBVVE=; b=f6Bv0QxPzwNkNG
	XbwtCrayys6XybEV//sDwoWuR7VQK6a+G8GlA2gzfGQmiONY+7nLNFNre01k6/gWCpUYpEMa/bOJW
	EajZE6/OQxtDZ41RWynto059s73OEV1LWEG8YdwineXCEqOHXDupv0LYHGsCyYf2LjndulBM0KiVk
	DudnzgrBbvkVaxCfC7RF/5WJCrSrxYM4j31b2BjjBwN3X1fH4pqyyn9hR62AayVIeqNIAx4MN/oYM
	HL4on3BOYJ0/N/yqsJ79GOxZR6HC9qybDYHKu7Uwln+HLlIO/4leKnCGixx/oCnDjjCwNYFAWrK26
	BTiblGab5kMuYg2EnPng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRE-0000000DDrl-2OKJ;
	Wed, 23 Dec 2026 12:27:25 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLR2-0000000DDXt-0y23
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:20 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c5690bc00e9so303418866b.3
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028830; x=1798633630; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aTsVgv7HLOxR1gMeCEzrNGXcqkqmmo9TpmKcomtBVVE=;
        b=MAPcj/UIgXvLCU1HB/m+5Z/82EdJUI2OU9cpKdXdT4jXucLEPecF91NWR4HeglCFOR
         jyDJAmxQqNRh4/7/sEK71d8yEXE9SQz1LZPaLe50Dk03naYuwW8Qn9K2Nd5g70HFFHWp
         k1iWsrg1vQpD8dhWECqDjoOZQ4loBGM2Lli/TFaQ2HkRwLGEz0K7sMjrtKs0szXy8pwV
         8p/3rbrGAAYD4fQ2q5OPaNtM0/uOMTrJ0nRXKRNNsTZr1Ff8tFQg5c/zRgiiovXQCQLQ
         KuDRQ911bKFvScujse71eofDWtdekd7OXnwzAyG7ylbeUYzOcVGYGSQD6DsFyf3zxq2X
         3Bqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028830; x=1798633630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aTsVgv7HLOxR1gMeCEzrNGXcqkqmmo9TpmKcomtBVVE=;
        b=h5FRAAf0ZHEdjNxS8fRGvB4Qc/ClyB5YmY/abNuWH6jL2EMv+ZL9evcbax4IsTne+7
         7ZD4ygbgUZIfuH+HRXb5hNAoI7nBK86pIGPWLhATAxN34pelO5GLXZtFUNk2+omCi3NN
         WSbhBrAs7pMLr1rt6fEV2qRe4CijN4oC73GZyrdhIFve2SGQDLcLXkV7RMKZ1rPg4VEi
         61GNKr7Qxc5oZXlF+ORgi7F7NcatNano7pVsRZJK8MYQJtV+CVEA4YyQT8UFISM00AS7
         OS6FZogycwHGNZ1z8s+hTOxcgY8dAZRtKfoou0hZtFqjpa0WujXQKUdwsvsBioCAGw/d
         wDdw==
X-Forwarded-Encrypted: i=1; AL+hErH5bIsQ84zE0mjYnecl4Y2HXX4J0q/+Qpj2uCz2vHU2eAsqlI5Vo2tgWqg9ul8sTjnfzcRVJs0=@lists.infradead.org
X-Gm-Message-State: AB4q+uF8+mkSjDdUaNQASWMm1gEye/zZ4jZWal6560YmIVFMHOe2M2M5
	CmqlcvULWNfOydW6x2Dy2oRWW7Y0NkX5/UhLB6amWDji38I9jYVnv+bHX85UVYMW2g==
X-Gm-Gg: AZFdTZc6VxiRrbAlchFlRGSrtFxqbKuKhP08GyGp9FtTNL7j/KRWABS6Ho8t8VsIbfl
	q/hRBOU3keo2ma81Wl9qg4fA7vCOj2QS0T7n7QPuRYGbRGdxYpQ+e2P+KtMeo6bmEAzbatn7Brq
	nMsksHnqmOgvQvyMSLnumWodyNXt51mVU8FHqs9v1G8wKnbIqd6IleQ06t+6Kv37+S47wqE9PG6
	g311kmeBrjMFKGU9sejwVMU12jUZnPLYVMS7SuhipDT/gii5S2dwU7ifSfFRKyc0pArjqRrzgoi
	o/uACbDjHBkmDNvu9I0sR4zET75gRnPYU5pT4euc0VkLvXMsuvkawMF9Ls0QpQng66IZeYGBa5J
	UWzxcHVP5Ub8F/Yf/LblfIjF0YC6NnvN0gFWryBsW1S8ka0rp9Q0OPUicricXtRVGA2i/pGNeql
	AEhPwEn5W09WJ9LsfpKXnot0dg6vqFd8UTo3KeNXBhrIMqpO3mVCN+bqkdYxLDzCAAyrrZriqbE
	R+Hq1gXjWVoFM7YzCuluk892NFE2X/XemKxWNzoMl8lEgIFQYZ/1GIE+7PHeOopsTtJJAmSvNRi
	5/XUY8mHQpAQq4xdFMcW7SRMQISawHRn4MwtctESar/5Gr+2auI0pFGEIuUaMzoBB5pZ51SSZ/w
	zETj14vBGXYuRJuP7qOJhH8sSwfll3F3HTa+O0bddebxAiHzV5lcGFxZ4OvvybrKRzgdKBjZSct
	uAvDrsm+cjc4+kJ2ZgW7l+RdVFK5menS8ZvbfSHeT5CWmhLSfCuyqAGlJWjBDfT7bYBmiuzOjAN
	OS/RKbJpdLqzWzesg9jOW0dT/Qugs4lnroQWqcHM+jZ+fjqhxcEOrQ7XJwcvmEUQd4JobGWvwje
	CGKQZiAhjT5jr8j6De4JCkcrETUIvEVJdg==
X-Received: by 2002:a17:907:9281:b0:c55:455d:18d1 with SMTP id a640c23a62f3a-c59ea80eea6mr382965366b.35.1798028830202;
        Wed, 23 Dec 2026 04:27:10 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:09 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 05/12] wifi: ath11k: count the last user of a full MU PPDU
Date: Wed, 23 Dec 2026 13:26:55 +0100
Message-ID: <5f32f76f729395140f73956c616b1fd1d13ef057.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042712_313391_301155E9 
X-CRM114-Status: GOOD (  11.77  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_get_ppdu_user_index() and ath11k_htt_update_ppdu_stats() loop up
to HTT_PPDU_STATS_MAX_USERS - 1 and leave the last of the eight entries
of user_stats[] unused. In a PPDU to eight stations the eighth one gets
no entry: its PPDU statistics are thrown away, and its TX rate and TX
duration miss the PPDU.

Use all entries.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 17623496d968e..c361472fd40a3 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1231,7 +1231,7 @@ static inline int ath11k_get_ppdu_user_index(struct htt_ppdu_stats *ppdu_stats,
 {
 	int i;
 
-	for (i = 0; i < HTT_PPDU_STATS_MAX_USERS - 1; i++) {
+	for (i = 0; i < HTT_PPDU_STATS_MAX_USERS; i++) {
 		if (ppdu_stats->user_stats[i].is_valid_peer_id) {
 			if (peer_id == ppdu_stats->user_stats[i].peer_id)
 				return i;
@@ -1518,7 +1518,7 @@ static void ath11k_htt_update_ppdu_stats(struct ath11k *ar,
 {
 	u8 user;
 
-	for (user = 0; user < HTT_PPDU_STATS_MAX_USERS - 1; user++)
+	for (user = 0; user < HTT_PPDU_STATS_MAX_USERS; user++)
 		ath11k_update_per_peer_tx_stats(ar, ppdu_stats, user);
 }
 
-- 
2.53.0


