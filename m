Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C2A60A263D
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yFPiQBEY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=TGIcB5wW;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ccWZLBG8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=papphc+g4k1Ds3er1gNyzQkpuoHpbkbmvE8cZzGS52I=; b=yFPiQBEY+bIKw/eGMOkKhixtXX
	IGiomBuEhISHQNQRNkMHPkcEyt4Z1c+7QldNnhMfC4VV3BuawyI+PjYBtw411kmntEQT+VFj2oxEa
	IMcA/66DLlxlwCCJwR/pQdxboeCiox0p3CBmzThildxYn1w9kKs2uwdHmDW8QBYUhlG73QV9hOyzi
	wTh0YhP4lCPrSrRQy3yDR3tJJ46IgLI6Fy9E1GxjH1BDZDpC7KfNKcgrXbqydjRc1W4bCEqC70F1g
	zznRqWezfi3t302obcOjK+SsmR1et7Mk7dZh40c1dZ/dTcwZpNXVlfmkhAL7SGViFOQrSMee72tz4
	X5Sqdc4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLM8-0000000DAQG-1Xq2;
	Wed, 23 Dec 2026 12:22:08 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLM3-0000000DA87-0Jjx
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:22:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=papphc+g4k1Ds3er1gNyzQkpuoHpbkbmvE8cZzGS52I=; b=TGIcB5wWrlNbiLdqDtB+4QxC05
	SDzooX89OoOKbjZtG9npWtD9Mb0Z25KHF9tHt2ys6l0Zf0DqTH02yP4nTS2FMpSCZo19PIu4ucXw/
	T+8b1FD7MGKP+Fl444b1cTpxytkrG/b+ZY+dPgHMa9Hl5fH7ulGneqmz7beSqbRuoxyatgP7eXlrU
	InirSrMzMudpC9D929+a81BZy/PviI2NYWr2DBZXgzxPNHI1JrD4kYaQehOscBJXVWVazVOXC1QLW
	C0PlzeJlnOUB2rffQeF5ls1VwEGqUoHSRDgRzf7DWBLeT07zELwlKKKP5lQl1K3qbNZvPUtexPkLQ
	Q1WgsFXw==;
Received: from mail-ej1-f50.google.com ([209.85.218.50])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLy-0000000CBGB-2sx3
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:22:01 +0000
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c56b64846dbso337658466b.1
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028516; x=1798633316; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=papphc+g4k1Ds3er1gNyzQkpuoHpbkbmvE8cZzGS52I=;
        b=ccWZLBG891Gdrvx1+AyaY1NCHkVoxDvqjD2LgD3RDy7pz/e0CUfai4xN46hETH+zxS
         FbBVzc507NABKUNxJZTPx9JDsJ3wlRJ/fOf7H+3Qpep1NKaFs4x6I7YrKj3iTz+zvLlp
         ovNWD/CtLgN/WOH1/VRbw8GSCunsxqCrueaFU1Yr+w8PbS36rsUbl+1yAiI0wKUfGzqr
         TfJ2ZZEXKzzkPxRbaoFSEdt5xjybkL+kvsh83RDdNStfFUlcAxFut+dV2dTqPwjIVZ6k
         obNWGcpz36jikyhrB2K1HPuMr0Cki2fWuZsws7HSzDvsSRKd2OuOK8R84MxdXSDRvQYl
         tJjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028516; x=1798633316;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=papphc+g4k1Ds3er1gNyzQkpuoHpbkbmvE8cZzGS52I=;
        b=aZcAWJWwAxG8hW2iIX/dlX+tmo5bkiE1NIN7diC6hqRC6ciJOIVaXl71+t8pePwP8e
         /5JM8Ctk0GkCAmjakJZC8NQQBaQTJ2luT0hvSS1IlDew1c5jfJcbEV1DXPw9epR9+4cF
         DqCxjaxF0Fw296ync2klDjNrLZ5pAkNsvG+36kwoTa6ePXP0AXCzLCDHs/DGXHLEQv4D
         T9NkRdYjBAJLKXBR/myE14xtA8BwUmjQzLrvEMyvCdwt6L66gseZJ4H2FJ+YBIOIcMNO
         /YMCbSSAx6YtzcCejkPpSTFrDwstnB/OpF0oMrr1n8Z+wtlgYsnS3U75anWERuShkvS9
         uIRw==
X-Forwarded-Encrypted: i=1; AL+hErFdNfGFF27kUEPV3/+9wXoPUJIartz8BULU5DOavaXP4gAMN6jew+8X18rdmtk2I4YMzRYuHUU=@lists.infradead.org
X-Gm-Message-State: AB4q+uHBwy2Xowx4lL0GvsEJUAeCbGa5LSH17kZ1JJ1rQkuq8QvNH6ri
	a/3R8VITsPsQo8yOV7yyHaYbSIF5T3xuzEPtvkkO69kEetj2g9GNE4mBPeK77a6/Zw==
X-Gm-Gg: AZFdTZc6+tdQ2g36jEbt+xSXoMpDJDXkBReF03oFlG1ehXGzj66ZqQqA12H5esBgdk4
	2fkdXPLdrzk0YKLuh3jnLT5PB+nVtRmGtFYZwGhSkH0Jz4ANPoZZCznTOP0/bAJ/o6w+dHS9gsK
	4mvLWojgNlotifcVlWT7W6V/w7uq0HoWHVdpbbTLRia0vhFUML9GkwHM6196Hkat94y+6a6KFMc
	9nacy1v9Jl4Ab1Be9LLM08OyG8BU4iGkybDOHUMS3U2ykQ92SJEn1Ja4wJdbGuABmP6kTUtd0pa
	9uCtz43708EqEIeQUmAEw3UF2UfKukKodkQyRk2mthcoiHDJqnV3omFTF0+riWy5zXpCYNm5wUg
	2Qjl7Skh9AGq9ssSaPQr6U7NRBjrPGB5s9n46IQBk1cdwYDP0ycGiaEGb5uHFxLYlefONpBQseD
	8Yt1oUSiAvaLkRF3dYWhs6owM9ekzduWxHdMqKsxX9ccUbm58xmncQLPHH0PZM0bK66hCEYK40g
	MwcjadnrldF7OviZ1cSuosLRqouas27d5veNfo40b+/IdXu+qKSgxP02PfrGroBkrtTJcJ3Ln8x
	+/ShVhpXJmYn0JlbVM4kz+8zNh5k40XBFhI3Twn6mIeAkZtEljiZDJwwMEnIFIwSsbiRy56pmF4
	U9SYXfRIfGFZSoI6YNkleGqbSLzmD8K0uZLsRrmhdUpcNJV9y3GXrxFtJad30+WCnv/RKq8CbnC
	u92k4B7GLE54XeVkpyo1zQbMBWZP0t0PwkPTJ3zIitsq9vEUH9+Jube0u0B6SKsVbZ2+60uZkE8
	K2ec0a4dnAjjpikV0PdcVFmFVz057RSdaoYx5Rf6tXYfHljcsXl6a3el6WakFr+dZLNkke1P/l2
	7br/IAYdPe8NO79+7v1nGAOXhfBMT2SAfA==
X-Received: by 2002:a17:907:9495:b0:c59:9c9d:56c with SMTP id a640c23a62f3a-c59ea825a4emr401562766b.19.1798028515877;
        Wed, 23 Dec 2026 04:21:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.21.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:55 -0800 (PST)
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
Subject: [PATCH ath-next 00/12] wifi: ath11k, ath12k: HTT statistics fixes
Date: Wed, 23 Dec 2026 13:21:40 +0100
Message-ID: <cover.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122159_523997_7CC9639B 
X-CRM114-Status: GOOD (  10.89  )
X-Spam-Score: -0.2 (/)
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
Message-ID: <20261223122140.YiyXtqF6LxuunxquWCbrdwYzSbtXtb8fNwn0MLhvMW0@z>

Fixes for the statistics and packet log messages of the firmware. I found
them in a code review with an LLM (Claude), while adding more statistics.

3/12 and 4/12 fix a use-after-free when the firmware answers a statistics
request after three seconds. 5/12 to 12/12 correct what is shown.

1/12 and 2/12 check the length the firmware gives. They are hardening: I
know of no firmware that sends a wrong one, except that the one of the
IPQ8074 counts four bytes too many for a control frame, which 1/12 allows.

On IPQ8074 hw2.0 with WLAN.HK.2.12-01460, 26 statistics types give an
answer, and none of them trips the new length checks. A reset of type 37
no longer clears type 5.

The ath12k half of 5/12 is posted by Goran Sustek:
https://lore.kernel.org/r/20261111204823.88785-1-gsustek@gmail.com

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (12):
  wifi: ath11k: check the payload length of HTT statistics messages
  wifi: ath12k: count the header in the length check of the HTT stats
  wifi: ath11k: fix use-after-free of the HTT stats request
  wifi: ath12k: fix use-after-free of the HTT stats request
  wifi: ath11k: count the last user of a full MU PPDU
  wifi: ath11k: reset the HTT stats types above 31
  wifi: ath11k: print the sent management frames in the peer stats
  wifi: ath12k: print the probing count of the DL OFDMA scheduler
  wifi: ath11k: trace the whole packet log message
  wifi: ath11k: trace the whole PPDU statistics message
  wifi: ath11k: print vdev and parameter in the right order
  wifi: ath12k: print vdev and parameter in the right order

 drivers/net/wireless/ath/ath11k/debugfs.h     | 10 ---
 .../wireless/ath/ath11k/debugfs_htt_stats.c   | 82 ++++++++++---------
 .../wireless/ath/ath11k/debugfs_htt_stats.h   |  6 +-
 drivers/net/wireless/ath/ath11k/debugfs_sta.c | 11 +--
 drivers/net/wireless/ath/ath11k/dp_rx.c       | 19 +++--
 drivers/net/wireless/ath/ath11k/mac.c         |  2 +-
 .../wireless/ath/ath12k/debugfs_htt_stats.c   | 79 +++++++++---------
 drivers/net/wireless/ath/ath12k/mac.c         |  2 +-
 8 files changed, 102 insertions(+), 109 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0


