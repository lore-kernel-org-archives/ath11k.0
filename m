Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70289606A68C
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 13:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vgr7qzFj;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=GGOGXx7W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=s0RSrTdrIaLMnDHJFNiSJgUkUsya2ceW5HvSe7AcVZQ=; b=Vgr7qzFjYI4Kw/FC9h4VojLBsr
	ZiWd9/xG9YlYMtSwSrH8re5xEPsCG2ZNnfU+f6Kog1YGCA6jWIE6I77IusvMv3t9XsgzK2OqtennD
	vW5yVAMcUvxEtmftb8aKLHmEFBjDc34hBrn8b21fRihQzQNg6Y4dy/DRGmF6ZKJj+0rt4JM5oaQTz
	ow+Z+npNMPh9gSQTBYo5jKnl9e+qHnqyPJk+E291mueGPeUYBtXNjj7L35MRGMtQAt7KRYVEsB0uB
	uzI0E0YuAQd8TNWedtcM2UFCRg6fIUIo+PdnSkRUGePd8npIyzwbHjLTXFho+lBjCt9V+5A7+cHbY
	6Z4kroKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMaf-0000000DYhh-2gtF;
	Wed, 23 Dec 2026 13:41:13 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMad-0000000DYh2-0Za4
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 13:41:12 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so1631160a12.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 05:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798033269; x=1798638069; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s0RSrTdrIaLMnDHJFNiSJgUkUsya2ceW5HvSe7AcVZQ=;
        b=GGOGXx7WqdUNiYm852N74n0YHcWnsG2IqwYsHWPLVAz+SEc51BsKMbez+yftt09hJ1
         Gc5SqnXpGRDRHKI6jGxdP0JyE0tL8BBuYghTkjg4pYPTuW49MAsdCQZ21Sg2JYxsFVpd
         BOWBgT4nvA67NsZnqqZ9TbUfirRCJVRQJ3aXLDyYzd9BpDoXwAu71hXPlnkYuodLYyET
         W41odAfBsua572YZk3ea1os/J0FD7K7dHQ9XpJHfSJs2a4rBMDytbC/QgQPWWx08hBnV
         FJzV9sb7LBAvbjeaqkyV/DmpOeJhF9zF9UeKz8gZAQkMoqsFQpL+09MRUNSAC1VnT3ZU
         fR5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033269; x=1798638069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s0RSrTdrIaLMnDHJFNiSJgUkUsya2ceW5HvSe7AcVZQ=;
        b=DCRfkSOMup4DzrWg3RsWLV6Q6/HCIHmaDhsqdadyOq82TYcevGHaTptgHQariqMPKi
         4XUjI4YdAK5YUiny+kWVyxvYdXn6SaXgPSZsP4CZc1Y1vrqY4imRk12a8X1o8WipuTKv
         m0XEA1OV9iMcSG1uKaMSAGbzlP2uss7tP3DTvmxQEgpjRBCuVELPwT20KVsYkGZHsdo5
         5QPx7Hpb1waB2+JKjtXO3yWQ3xYCS1gFyEgoU37s1T01E6MOWrI5lEvoGHrG3cLBlJJT
         BRtm9O8mp/TF9XU7QRkdoHDTwyfUcCyabHPsUX1hSmSmrgWbdgjOljFgo6weEd45b7PX
         +Qwg==
X-Forwarded-Encrypted: i=1; AL+hErF+Up0eQ54AfLIY/5UhZcoHowOCS+Y84SEC5m4p2M5tC7bsOyVK2AgRvvK/iQ8q1tWqJWGJ0jU=@lists.infradead.org
X-Gm-Message-State: AB4q+uG32SSijnn6J/WkEGzy5aeSENN41teuRxSN+gOTJ1ep0y+FGoje
	eVJDPu3ddgbSS3epppCPlqXWPv+ef6MEbKX70XeIN4sUa5MsHmXF9WMLmzWy5l+y2Q==
X-Gm-Gg: AZFdTZfUsFIEF0UtC51tBnfYsfDSSoXoMdi9sltZyH1NYYRe1z4bZAkzCHbtoZvy8gT
	VsKJHrHa1AjFQZhUeorcQsVYZU0nA62trs8fL5wmbwIiJRNdGHOTDQOwwQh+viJ/urPnqGKILls
	N35vwR3UeXuoR3pPpBmXL2ghD5SzaA7YJ6wXPC5dsd2hwK9+PDXYOPfjtQLtsIlL+1akOo3ACTx
	WQvPpeOZvd7FYxTiHVMQWZMXKJ4OUknSGBiuNQu2Hd1jGf1oWUWvLXjTnHgHWFUDGaMPJqe1pH7
	YTUbNCWfX5fJ8WlQtYcfXgA1euLNtCtkyNNIp1WaOuR4MzDri4awEX9TDbGaA4y8/M5KTyEQPik
	8XLUgf0s8xg87cCEzgkGinhW8ng8xi+zzlgoLMN6o2Rs68ddvwOVLz/3sBlq3KjLhsUzWwDgYLa
	dhTA3JqKnbB2sC9iN8YdSAfLWQdiF/XBJaDNcUL+GrDdpQeiofRhKN3ZMl3yOCYgCuzWSfd1KKO
	unRJCH8n48hfqMJEDZrINyXAgUmUIwcTvIZfNhJEs907DCm/AhckerXgzLiiosBfJsI0dk5xxla
	fJ+RFfrdawxa4Q3N6jJ4QWKISKjI4hC/vbWBRAF05d7dpZuUKlCQCSgpEHdOZYHrd0/Fav7zpni
	t8tpVbaTYg6X7RFLeFF3Buz5T0EG9gu6rXaUugK8RvzVJuWBwGB+kuVZmjtI/V15cPKren1Wfm2
	K7FbBANg7C6c4GzKl+/5eGgsYkpKmtAFN8PS3MFQkRNO4v9npv2T49jQA0MWiuRS8YLh2Yc2iNd
	BBzzMY3L8MczHoMhIxGGYIqMy5BMbGkggPtZWAqBayBH0enasC4EH5vAKhSqHMqOjnKZTaijqUF
	6goVJvp/3+Xt92hIEIFpB/btS2g1n+k/PA==
X-Received: by 2002:a05:6402:444b:b0:6b7:f00e:5e56 with SMTP id 4fb4d7f45d1cf-6d2fce4bbfamr3413303a12.1.1798033269187;
        Wed, 23 Dec 2026 05:41:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1c41a565bsm2169518a12.21.2026.12.23.05.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:41:08 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 00/12] wifi: ath11k, ath12k: keep settings over a firmware restart
Date: Wed, 23 Dec 2026 14:40:54 +0100
Message-ID: <cover.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_054111_198000_720E7066 
X-CRM114-Status: UNSURE (   9.35  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After a firmware restart mac80211 adds the interfaces and stations again,
but does not repeat every setting it passed on before. ath11k and ath12k
lose these without a word to userspace: the TX power of the radio, the TX
power limit of a station, the rate mask of an interface, the 4-address
mode of a station, the BSS color, spatial reuse and TWT of a BSS, and the
SAR table. 1/12 to 10/12 send them again. The 4-address mode is for
ath12k here, the ath11k fix is part of my AP_VLAN series [1].

11/12 and 12/12 keep TWT on when a second interface of the radio does not
use it. They are here because 8/12 and 9/12 send TWT again for every
interface.

I found these bugs in a code review with an LLM (Claude).

Tested on an IPQ8074 hw2.0 AP with WLAN.HK.2.12-01460. With the TX power
of both radios set to 25 dBm, the firmware reports 30 dBm after a firmware
assert without 1/12 and 25 dBm with it, in three asserts each.

A 4-address station on an unencrypted BSS stays associated over a firmware
assert, and 20 Mbit/s of UDP to a host behind it go on without loss.

  TX power limit   signal at the station   after the restart
  none             -14 dBm
  5 dBm            -24 dBm                 -23 to -28 dBm

The rate stays within the mask (VHT-MCS 0 to 7) as well.

[1] https://lore.kernel.org/r/cover.1797994692.git.julius@bairaktaris.de

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (12):
  wifi: ath11k: keep the TX power over a restart
  wifi: ath12k: keep the TX power over a restart
  wifi: ath11k: keep the TX power limit of a station over a restart
  wifi: ath12k: keep the TX power limit of a station over a restart
  wifi: ath11k: keep the rate mask over a restart
  wifi: ath12k: keep the rate mask over a restart
  wifi: ath12k: keep the 4-address mode of a station over a restart
  wifi: ath11k: keep the HE settings of a BSS over a restart
  wifi: ath12k: keep the HE settings of a BSS over a restart
  wifi: ath11k: keep the SAR table over a restart
  wifi: ath11k: keep TWT on while an interface of the radio uses it
  wifi: ath12k: keep TWT on while an interface of the radio uses it

 drivers/net/wireless/ath/ath11k/core.h |   9 ++
 drivers/net/wireless/ath/ath11k/mac.c  | 188 ++++++++++++++++++-------
 drivers/net/wireless/ath/ath12k/core.h |  12 +-
 drivers/net/wireless/ath/ath12k/mac.c  | 144 +++++++++++++------
 4 files changed, 258 insertions(+), 95 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0


