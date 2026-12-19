Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20166606A685
	for <ath11k@archiver.kernel.org>; Sat, 19 Dec 2026 00:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=raXjMSZb;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ViIFbN2G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rYhc4XHuPZB92e3L9doI/PeIouxkftOzW6kvC84NKIs=; b=raXjMSZbmd/s3i
	MMefcL5nlNp1R+ae740SPcUJhz+RnxEe+a6YuBNUI1e3QXz5e1MM2VjJgQCO/dbT2drZj1ZjW+GlF
	zf6PjLv//dGfaQaeZAyyoRg4DIWGQw71jHloMUTbg3P8YgieAhESX+JJVdX7KzVvyg5/OBtgfA14m
	4UgxT1nrLu1Wnd7nP1foAOrFbM7cfXppoqX1QjJ4tdj0+8hEqZm5MWfKZiYZj0FYQb5TYCYDoCqtu
	jeoBhdKgZ4wihGhJmTEtCf8B/j0TN7DeMMVVnxppeBH+ffBBTAtR1/6T+CXzZ+0FZWw0AzJUAR1sn
	zrqoHDCs2oxajQhc9qiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiAX-00000003oLj-37gl;
	Sat, 19 Dec 2026 00:19:25 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiAT-00000003oBl-2tqn
	for ath11k@lists.infradead.org;
	Sat, 19 Dec 2026 00:19:23 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso2615688a12.2
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 16:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639560; x=1798244360; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rYhc4XHuPZB92e3L9doI/PeIouxkftOzW6kvC84NKIs=;
        b=ViIFbN2G7BurgT/721iTGQz0QYFR+8cox4KWywhZ//TuPz+QJOBRAtsoMRfbe+z5W6
         YbKen5SZVU4uG0hzAWtUlarYZHvlTkKKVZbUbzuVjYXTsOQ8chwfMYQX81DOvXe3IG/h
         4o+FLHGdc87nmmNpDtsR6WY6fAskSOTbPJdHrshotyRS5FHMkadmbkRDgndj/CpqVco4
         dosPDDp3YXazhd9PzELXiffi/OhBfLC73HqpDaTpGQ5IIDWKw/gPwXTSd8PJA3rWwjxt
         TtapXquvVj1BBigzRYgYURWxvzi6XLsqkP3LlWshWN7rCU6M6SLE3v1ZQ7fsEidiujQg
         a0UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639560; x=1798244360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rYhc4XHuPZB92e3L9doI/PeIouxkftOzW6kvC84NKIs=;
        b=sQg6MeCgM8qKxUiUJVwYuEwuVPGyoijJOy8wfnjkNsZ4xC+B1kLzspdLND/yFMSe3u
         +twf+z1GyLddiBa0H19D/IjellrO8pqQuBLLUwf8HiYgaZH85qaMX3+CzDDrH3OlSNCC
         L2IjbMnewp/G68C7sxV+sf8UCbFOxVpI4K8eCEQZsrFzVeliJJpijZb0B9NPMkTxxEtP
         AIeZCcgniFHZYtvtcnsopQZ/eLHuS9xDwsYekCA6rAZZUrURrXm9WLXXqkaKzdd8gq0E
         eNs+WcAC5YEk7OQwSRAEPave5CBI/fiberKJmp1lB6hdCsVtA/E4w4wVjZXSlmP2zNUP
         b1PA==
X-Forwarded-Encrypted: i=1; AL+hErF+2DPrRAfC/XxIZzNvv0ZbsurWwz/hEb8aG+nMrI2r3UvxyYJlnJCRVLKXyg623bt6SUuV09M=@lists.infradead.org
X-Gm-Message-State: AB4q+uEiWhMTSyre8ihcbDC9YNxZMX0IJ/Sc7Z7v0g+73j0vjoxNJvEN
	gcfA+UA58TM7KBfWPanWTCnuus98iKHj5PMHneI6bfUmxpfRsaMKcprkG8RvX+gY1Q==
X-Gm-Gg: AZFdTZfZCOjpJUNR8OZ5KFwCskAODOccpcIJvt6p9vmiHfwXgGvzWDdC3ECJNgExJI9
	H6A11I9B0v9QoO3q6f7HrqV9RqWq4YLjG4rJ0In0luRQA6uG10O4+++bwgIF+Mn5d0bZtoZrzFY
	SZi7no2uVCd7VVKX4miINW6MNQY236ZjOiSPBkJWme39rZXqRRf3Z8SGssyGULeJS+YpCxmJZy/
	bhvSN2HnnK9Vuf13SdmUZV5+RYvGWMY3+JMB1xTa8Qb2YygOq1s4Nuu95yxkE8DGoKAwOIoey6g
	KIK3R1nJSS8qiR2MaZttsFpFqXZLXlhRtYTmyHduD3msJj/KR5g5kgwcCBVNrPAMWAI771SNPN8
	uskCR+ZBYX2/6aTqfFWqB7CSp48cltyZNn8Z3PGjE3V2+efB9acD6y/pCi6Q2xPqWIdH8ORi6CE
	c3B/wIx3wGiIqz8Zggh5/gYGIpntp8KOMl4fjgjMQtI4lUMzTKkCjW28pez5dW70hQtbrRTMPMn
	FSFjRBMwtNjRo5WXENwVYcaoEAMcX90j5gHb4pkp5V7KMKLdkKeHCVhdhel0fFbuNUriFXq8Wgr
	nQ40Kd4PkLr67aRMgu8XCYWQAUQUZ7juYwnYTIE5++vUkTGG31K23oTABtIp2X7cp6xtrX9zwg6
	5cq/hKg1CxtD2ss4mTyEsE1F7idg0dEpi1seXvRlaJA1zuko44vWW3eKDaN7CXjRC+Oy9rUWNv0
	nGGzvdzphiHsRFgiEufGEtKEBV6WpLM46C2DOArPmyrk6Kpxtt5Kn0VocfLeITibM0LsL3/jzY8
	N4fT44OpFe+P47tVssvUWFmGUqvCzOXZNrAMukDMEZGZFPpLqCRw8PdHHk9PDcXIStm/SvTUDJ4
	1HfcFOUrVECJzF/TIhJG1QdG0xA1ZCzdvg==
X-Received: by 2002:a05:6402:c544:b0:6c2:4f9a:6d6a with SMTP id 4fb4d7f45d1cf-6cb35d412eamr3290027a12.22.1797639559767;
        Fri, 18 Dec 2026 16:19:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:19 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v4 4/8] wifi: mac80211: need the band only for a legacy rate in the AQL estimate
Date: Sat, 19 Dec 2026 01:19:07 +0100
Message-ID: <20261219001911.4120896-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219001911.4120896-1-julius@bairaktaris.de>
References: <20261219001911.4120896-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_161921_819231_66CE68E3 
X-CRM114-Status: GOOD (  17.61  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
v4:
- No change.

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


