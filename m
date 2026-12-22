Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2F360A2625
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 22:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e62/YS0/;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tRSLmZeq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Lsiy1108BiJPkhtmL88F7BWORMHoI26AjvnQHKPg4iI=; b=e62/YS0/SE8PnY
	ehYOHayCRyNpuf06HvXWu68C4JhAE5g/MEGIix6zfdu2GKyOxBPoKuHPFBLhMzZf4av7xn8D46z1s
	uBs00hur6gmE6UsbxSOdtvlZF/f5XJ9ffUoMA2twLpU0YD6IRGDK23suhf0CmLIkuIJIFpo5wktzN
	80+I4iS1rfhY+oHmB4tcSmZNMgEKx8Kg4y2kAEYZPsV7tAQT2ie6feikqc7bRMjmr18GBcMKVJN0r
	AO1TSla43zWW9FqZE44NlL6w8a8AA8iHPnzyeEGih9h1NILpWFZyjtGASzhcaBlmg8pvwOR2TwQ/s
	CwbuknJiFijqbYGm575w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg894-0000000BgqL-1JDk;
	Tue, 22 Dec 2026 22:15:46 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg891-0000000BglO-0tX6
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 22:15:44 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c559930c761so161192266b.2
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 14:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977741; x=1798582541; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lsiy1108BiJPkhtmL88F7BWORMHoI26AjvnQHKPg4iI=;
        b=tRSLmZeqxzWeL0TON1L8O7LciSW4ZNa13hwV3kGr1ZOQ0lCIihrN2wcyz+spbLewB4
         xYPpnC15o7VUJIAE5D3+ltPLPIgK/FDC+RFOKlK6ttnvr0VunyJs22yHJZBZEGTlsrPa
         Bmdo6XD66cXuoT1MMDuuKRNUGipdlUO9t9KPo6dNerqX0ogq8atcnp+ht04Ge01jC+fh
         1UKJmrzIEo3yhfabW0Ykon1iSUicnNDfw0wTqXY7nzrWUREVuyYCM4mL74TWfarFopsG
         5pPlZ4mn3MrFiyerq8J07qPiwVTT7YR4YzYpioFWnogKQqFy6rbA1fUBRCWxit6MyoEm
         n8AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977741; x=1798582541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lsiy1108BiJPkhtmL88F7BWORMHoI26AjvnQHKPg4iI=;
        b=tw7EbC46gy1d1M+AGtuHKTtrUbuZHIqqKt4+m99sOC/ZxLOuqcuCRRzvgp/Y0JvrM1
         tdZCC7+l374nrQ0WlHu5ZweK2JmwFULo4ft6QEuD++/89k68d94LGpWqGKRc1V+xU0TQ
         TGMbJedQCs5mzwsxjJ8rRB1SidBwhEJHiq67dGvRDyM6xlJyK+Sy8aJbJaMlUetYhoBo
         58yQuZlzw4Lnj2EWFLa5o59xEpxuwKJI3exGQxfKMHMlQG9lXZLu3kQtAx6l/xPCFfo2
         0d/XiBY/ULWdm3+f0oixpPO6tXe9jQ++75J8sr6j69T23BazPIGJEdUwPwYRQXkFFJKq
         OV5Q==
X-Forwarded-Encrypted: i=1; AL+hErFQAvCXfmZ9AjJiLN3O2ytqmv+IQEqSCM+Un7iwsvorgDyIg6SoFtHc4xqOTJYkiQ96w1mLmCA=@lists.infradead.org
X-Gm-Message-State: AB4q+uEVHFfllwgUpx75+Kk9DFmHRlFW7mAjnj93P1uo7fx7K7XSms4c
	/WStZyjjXG7WH2hn6xlTGlBYWF5J/UfyaN0891uYTPNh/GCEaB8964iAg1lK8Hctcw==
X-Gm-Gg: AZFdTZfHlV9+ibzRvaY+ou1Eqt9DwUV52MhTFRst1qgQVhS7nQFZGPU8PK4xBTzMZUu
	Lqyc6dfaFImjLGCW4Vl3xGDyxdTbx2Bpbe0xOiohlYx3KygYvWQxPBHAy9Ok/SGQIAev7UjdaT9
	X9y4QauG3oCZInKA75K88RZljOflysTYDI5y2EyTdw/RSikERU+S7/+75udOdfqyNrUBTEtAENX
	eXJjar8ySRff4weriQqK5grrMyCb1jrmIbmqvLth5egjpfcA1W1Qj7f87kdk0D5qQvZ52EYNLEx
	C7D+KVc2or23oilLQHIQxrL4nZZkM/vHozyHyUR1n1CfUgAoRSvrQNo2dNNCRm6xUgQcFCk12mW
	mVHWBIIAx4YiHBIkAaoiQVoCPDeGEu/E0hrOEScsKA2f/W1f+VNU4/IqVgRlJ5Z6nB/47gyGBLF
	vsqlCZADf7l8j8mEsNo9EympATSZQ0yIlGgqR2s4any0m9B72O3O4MRohz18yEi2cHPyCjgkrAJ
	vZRkf6BNE53mtHe+Mj2Fcp/ir4EoIQ+lwCn99NNqLZyt0CEngF5Ast4UnEuZUGSdvDlJzz/yRGX
	UCOeL8IZDK6N89GMf/sofMQGFVFPkhZ4vRvIhZQBg6jW83SJxnX08xkfmulAO1gj+JCi8VId5GP
	9ghkg1MbZVfxL4mb5kb6w1P+Qk971N2cdSnSMa4lD9ui92Ay0QFxoarHKe4ZUpVj84XqI7rIfQo
	DhbOduQlAUeSPbIz1KSPNpSfWu88q3UONZq88n6IpJbhbtsYfc4QgV1qqEu9z7EBNLhu4foicND
	ymwKYZMui0iLsUyhJ9gWA6PgvriyDkbu/quXl2ckldKZQfN5sg5C6XKqTIc7u4QJoxTLDKbM04W
	yUcK60hcWGOHgDJSiRfEh6L1sqYG3Rk=
X-Received: by 2002:a17:907:a287:b0:c59:9a7b:58e6 with SMTP id a640c23a62f3a-c59ea7fe1fbmr237107166b.9.1797977741540;
        Tue, 22 Dec 2026 14:15:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm280320566b.46.2026.12.22.14.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:15:41 -0800 (PST)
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
Subject: [PATCH wireless-next v5 3/6] wifi: mac80211: need the band only for a legacy rate in the AQL estimate
Date: Tue, 22 Dec 2026 23:15:32 +0100
Message-ID: <20261222221535.3685834-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222221535.3685834-1-julius@bairaktaris.de>
References: <20261222221535.3685834-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_141543_277955_E23AD18D 
X-CRM114-Status: GOOD (  17.38  )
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

ieee80211_calc_expected_tx_airtime() takes the band from the channel
context of vif->bss_conf. An MLD vif has none there, and band 0
(2.4 GHz) is used instead. ieee80211_fill_rate_info() then rejects every
rate when the wiphy has no 2.4 GHz sband, although only a legacy rate is
looked up in the bitrate table of the band, and AQL charges each frame
4 us.

mt7996 and mt7925 support AQL and MLO and report the rate as rate_info.
They take their bands from the EEPROM and from the firmware, so a card
without 2.4 GHz is affected.

Check the band only for a legacy rate. Pass NUM_NL80211_BANDS when the
vif has no channel context, and look a legacy bitrate up in each band
then: its duration depends only on the bitrate and on whether it is CCK,
and cfg80211 marks a bitrate as CCK in every band that has it. A legacy
last_rate index means nothing without its band, so that fallback gives
no estimate then.

Fixes: 8ed37e791960 ("mac80211: use rate provided via status->rate on ieee80211_tx_status_ext for AQL")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v5:
- Was patch 4. Name the affected drivers in the message, and shorten
  the message and the comments.

v4:
- No change.

v3:
- New.

 net/mac80211/airtime.c | 47 ++++++++++++++++++++++++++++++++----------
 1 file changed, 36 insertions(+), 11 deletions(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index d3b911fb711af..88ebe296d2c83 100644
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
@@ -678,13 +697,16 @@ static bool ieee80211_fill_rate_info(struct ieee80211_hw *hw,
 	if (stat->encoding != RX_ENC_LEGACY)
 		return true;
 
-	stat->rate_idx = 0;
-	for (i = 0; i < sband->n_bitrates; i++) {
-		if (ri->legacy != sband->bitrates[i].bitrate)
+	if (band < NUM_NL80211_BANDS)
+		return ieee80211_fill_legacy_rate(hw, stat, band, ri->legacy);
+
+	/* every band that has the bitrate gives the same duration */
+	for (band = 0; band < NUM_NL80211_BANDS; band++) {
+		if (band == NL80211_BAND_60GHZ || band == NL80211_BAND_S1GHZ)
 			continue;
 
-		stat->rate_idx = i;
-		return true;
+		if (ieee80211_fill_legacy_rate(hw, stat, band, ri->legacy))
+			return true;
 	}
 
 	return false;
@@ -727,6 +749,8 @@ static int ieee80211_fill_rx_status(struct ieee80211_rx_status *stat,
 	} else if (rate->flags & IEEE80211_TX_RC_MCS) {
 		stat->encoding = RX_ENC_HT;
 	} else {
+		if (band >= NUM_NL80211_BANDS)
+			return -1;
 		stat->encoding = RX_ENC_LEGACY;
 	}
 
@@ -827,11 +851,12 @@ u32 ieee80211_calc_expected_tx_airtime(struct ieee80211_hw *hw,
 	int rateidx;
 	bool cck, short_pream;
 	u32 basic_rates;
-	u8 band = 0;
+	u8 band = NUM_NL80211_BANDS;
 	u16 rate;
 
 	len += 38; /* Ethernet header length */
 
+	/* NULL for an MLD vif */
 	conf = rcu_dereference(vif->bss_conf.chanctx_conf);
 	if (conf)
 		band = conf->def.chan->band;
-- 
2.53.0


