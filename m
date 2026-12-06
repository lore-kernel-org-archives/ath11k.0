Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B2660A2603
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 21:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=npV4u9Ma;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L3tBA1vy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bycj/7DI0EHGw54agw7aWAqjMmeBMk+cg+O+tziEeKA=; b=npV4u9MazI6UrA
	jq0CA3ML1unyx3ttQSqkmMFDtaN0mSULvQybfFtyht5lbu00MonAiTtNCAgCUHh8Mbzcokxolbn1h
	Aszv8r+RuOe6UWwT7LPVCbQ+lHmfibAe/T9IyQi/tmyrM6I1vjXHFaSscNtLklIUAkmDXVJf/k750
	Frmo+qE+NJ1LNKfoGS+oHpt/0QjHib3Hx+Sq4S14Rs1A1yW/7F87i4g5fYlrcY0+3IQYhn1390Ndq
	k5PJ+GQ+7AkOExxxDwy4tmO+Xp0uheQJ29BoTT69EUyo2vkNEr4qKgY4nmVPnOg/Ts4ZbYOclS522
	bQh/ewu+r6vM8clepg1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsc-000000045jh-23jU;
	Sun, 06 Dec 2026 21:34:46 +0000
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsY-000000045ZU-1bxR
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 21:34:44 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so3278471a12.3
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 13:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592881; x=1797197681; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bycj/7DI0EHGw54agw7aWAqjMmeBMk+cg+O+tziEeKA=;
        b=L3tBA1vyyY3LAxN3DLBY6vDR7Tc0C0Z5tr8ftBu/UXy44m/CEFac3S0Dzm4u1cZ09E
         M5ySe3l7KBEQtPn2cSwD8zKV5KcGLZyLf8VQgqVhIb9ZXNOwjNCWwVtS+kJ9Z7x+H1/9
         DjtJ3eJXua6Pnedn0/5M4heEADRAYjMdDsewoIminPLpxlC5Jt50exNiBysShGML6HMS
         tKpwB5Nko8YbDxgO7YhgNixEz0y4QGKa563jkN1l0kO4/OBaRAuAHhh5M7MVjIs+yM1j
         cs4xD/DZBYQb3E+nqyv4Jk+7J2BxcGJQTwh9rAT/VOllDx+ZqbJJbnpaMe9UV2HHR1jR
         yFEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592881; x=1797197681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bycj/7DI0EHGw54agw7aWAqjMmeBMk+cg+O+tziEeKA=;
        b=Uhbx1497I2IG4jlXOu3M/phFW2lHEotvAX1ajdGbws8xctJTb1rb6hEAkZzs6HeRqy
         oSra2H3zVuLXxObkuF2NmiZkmqv9R1ssHyscNffx36VW/ubpCqoLrj+gEczIERafAQsM
         7ABwAIYkUDLsGQ6pm4Zwbqe7LkiSJ4hDwSrpVZ5q9g9kpfrkrjE+ybqD7/yQ4UTJi+ED
         so0cli64s4WHCPoICLLAAEAbxjKax31YtD171kkxCtE6NWdGXU+tMlZPe57lS8TrQavw
         iTiFlAtdVXYjU/xBrWZqQ6elF9Zy0fbKVmkjDk1wgiXO+O6QH6sSmHk1u1H8VY+XIjuj
         oXrw==
X-Forwarded-Encrypted: i=1; AL+hErHLvfN8ZCVbuuJ7FRXOyWkqqS47LgG/j+IgZR+HKrs40SCTV2x/YUk1pQwFb3i2+EhKnAbW/cA=@lists.infradead.org
X-Gm-Message-State: AB4q+uGZOk936VVVCHEsVXUx8cwxyBHpo5rfKSmjK3dIaUdUJzvDC0eE
	NFhztcs9kyP1k3v0sqivsM4/reBYss7Ma4HB2LCCKrZvlPMc8oHZxJv9FSSQB4mxnyjeSwcqVKN
	eBSRdsHht
X-Gm-Gg: AZFdTZdxEkyd42zkrW31JLEGzd8IezByE3jMahv7dvo/1GPMTzA4EJCnreAA/3h+nFn
	gUXNLuNGFeLdIyag64i+b+ol0vMSBNpQyKJGBMUfMtIsYDXbHTjSzfSM543LTBNhc0733DK9rMv
	+lSo4J3k8A0kE05cPiT7ycLFkb3K5Ln7/rqvIFuLu0DsBHcrERmLxhVVcR2X8nUJySDwYBcgg5W
	5bsJDfFcOHksqmX3fxJkn1X4O1G7g0vyfhUdrPTu71dmVjEZfp+4GHmqtQdRZGyTZQsup3GRJOc
	RO7/5wqzqClp0y68WX/tkqHSfTi4rFAOXdQ3xldix3L47KRH1j4fJfstJGeOi6M/CXibiQZ2Xa6
	mlg46bcGINkVdeHF5iiwb0eJFn22LT3vzpgyRqfySFtPZctWGD1yRCQnrYT0e0J+weIhMx2zCCd
	tePX/7O5+Y+VRtBKrPTwdzBmBnrDPVZYOE5MguL8Fz/chLvhqvhQlD4JnZC6sYaub88phalbIiU
	vlQE0AW96i26DaNo9KAPxKifiFmyz6bxj7WhDCoyR4ZifvAReJF5b6ueP3IAFLZkUy25Fkj4J51
	GlKFwRu6XCRRaE47wsPymOajidoyyy2bSVrM4OMb5wC/BUJB7FlXBVjWZwY5jZOV3+Ed26Ke3+p
	stQVE0EfMVDJT5TZ+/RkNM5W7SM7sksAJRDG5uLZvkKBU5BmCBET/jl0CmkTOIBff9AMoPXdol7
	iqeqxhb0SyJdwRRMpskWGp2pXQNLL30NfVY2czi+MjrASccffNatkqboTF/Q2cA7ZCMxipEHlMw
	quKXgoNONJVsekQs/XHbF7dYw1UC3lQAyZdNdkSzJFJQ8kJxsueAV55dku92y3iEI8StCaYiPzN
	V5Kmo5dFtFvNwZxlZu+LPq0sy3Q7DMZO9ROHhhijcuQ=
X-Received: by 2002:a05:6402:1cc9:b0:6ac:bd53:d29a with SMTP id 4fb4d7f45d1cf-6bcc0bf908fmr4292758a12.3.1796592879917;
        Sun, 06 Dec 2026 13:34:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:39 -0800 (PST)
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
Subject: [PATCH wireless-next v3 4/8] wifi: mac80211: need the band only for a legacy rate in the AQL estimate
Date: Sun,  6 Dec 2026 22:34:29 +0100
Message-ID: <20261206213433.2093409-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206213433.2093409-1-julius@bairaktaris.de>
References: <20261206213433.2093409-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_133442_468486_08165EF1 
X-CRM114-Status: GOOD (  16.76  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ieee80211_fill_rate_info() rejects every rate when the wiphy has no sband
for the band it is given, although only a legacy rate is looked up in the
bitrate table of the band. HT, VHT, HE and EHT durations come from the MCS
tables alone.

ieee80211_calc_expected_tx_airtime() takes the band from the channel
context of vif->bss_conf, which an MLD vif does not have, and uses band 0
(2.4 GHz) then. On a wiphy without 2.4 GHz the last_rate_info of the
station is rejected whatever its encoding, and AQL charges each frame
4 us unless last_rate holds a valid rate. On a wiphy with 2.4 GHz a
legacy last_rate index is looked up in the 2.4 GHz table, where it names
a different rate than in the 5 or 6 GHz table it came from.

Check the band only for a legacy rate. Pass NUM_NL80211_BANDS when the
vif has no channel context, and look a legacy bitrate up in each band
then: its duration depends only on the bitrate and on whether it is CCK,
and cfg80211 marks a bitrate as CCK in every band that has it. A legacy
last_rate index cannot be resolved without its band, so that fallback
gives no estimate then.

Fixes: 8ed37e791960 ("mac80211: use rate provided via status->rate on ieee80211_tx_status_ext for AQL")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- New. Found by the hosted Sashiko review of v2, on v2 4/7: on an
  MLD vif ieee80211_8023_gso_fits() and the AQL charge used band 0.

 net/mac80211/airtime.c | 52 +++++++++++++++++++++++++++++++++---------
 1 file changed, 41 insertions(+), 11 deletions(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index d3b911fb711af..579e77f49e9d8 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -622,15 +622,34 @@ u32 ieee80211_calc_rx_airtime(struct ieee80211_hw *hw,
 }
 EXPORT_SYMBOL_GPL(ieee80211_calc_rx_airtime);
 
-static bool ieee80211_fill_rate_info(struct ieee80211_hw *hw,
-				     struct ieee80211_rx_status *stat, u8 band,
-				     struct rate_info *ri)
+static bool ieee80211_fill_legacy_rate(struct ieee80211_hw *hw,
+				       struct ieee80211_rx_status *stat,
+				       u8 band, u16 bitrate)
 {
 	struct ieee80211_supported_band *sband = hw->wiphy->bands[band];
 	int i;
 
-	if (!ri || !sband)
-	    return false;
+	if (!sband)
+		return false;
+
+	for (i = 0; i < sband->n_bitrates; i++) {
+		if (bitrate != sband->bitrates[i].bitrate)
+			continue;
+
+		stat->band = band;
+		stat->rate_idx = i;
+		return true;
+	}
+
+	return false;
+}
+
+static bool ieee80211_fill_rate_info(struct ieee80211_hw *hw,
+				     struct ieee80211_rx_status *stat, u8 band,
+				     struct rate_info *ri)
+{
+	if (!ri)
+		return false;
 
 	/*
 	 * ieee80211_get_rate_duration() only handles these widths. Drivers
@@ -678,13 +697,20 @@ static bool ieee80211_fill_rate_info(struct ieee80211_hw *hw,
 	if (stat->encoding != RX_ENC_LEGACY)
 		return true;
 
-	stat->rate_idx = 0;
-	for (i = 0; i < sband->n_bitrates; i++) {
-		if (ri->legacy != sband->bitrates[i].bitrate)
+	if (band < NUM_NL80211_BANDS)
+		return ieee80211_fill_legacy_rate(hw, stat, band, ri->legacy);
+
+	/*
+	 * The band is not known (an MLD vif). The duration of a legacy rate
+	 * depends only on its bitrate and on whether it is CCK, and cfg80211
+	 * marks a bitrate as CCK (mandatory B) in every band that has it.
+	 */
+	for (band = 0; band < NUM_NL80211_BANDS; band++) {
+		if (band == NL80211_BAND_60GHZ || band == NL80211_BAND_S1GHZ)
 			continue;
 
-		stat->rate_idx = i;
-		return true;
+		if (ieee80211_fill_legacy_rate(hw, stat, band, ri->legacy))
+			return true;
 	}
 
 	return false;
@@ -727,6 +753,9 @@ static int ieee80211_fill_rx_status(struct ieee80211_rx_status *stat,
 	} else if (rate->flags & IEEE80211_TX_RC_MCS) {
 		stat->encoding = RX_ENC_HT;
 	} else {
+		/* a legacy rate index means nothing without its band */
+		if (band >= NUM_NL80211_BANDS)
+			return -1;
 		stat->encoding = RX_ENC_LEGACY;
 	}
 
@@ -827,11 +856,12 @@ u32 ieee80211_calc_expected_tx_airtime(struct ieee80211_hw *hw,
 	int rateidx;
 	bool cck, short_pream;
 	u32 basic_rates;
-	u8 band = 0;
+	u8 band = NUM_NL80211_BANDS;
 	u16 rate;
 
 	len += 38; /* Ethernet header length */
 
+	/* an MLD vif has no channel context here, the band is not known */
 	conf = rcu_dereference(vif->bss_conf.chanctx_conf);
 	if (conf)
 		band = conf->def.chan->band;
-- 
2.53.0


