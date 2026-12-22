Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B85F606A333
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 21:22:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lGC8xx/a;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=X3glywxX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OapiMPu/xyYFAwhl+Y/+t/L/Z/dGIcTqfMhOXMqMGl4=; b=lGC8xx/aXoY+Ki
	OF9JF7+e8DaBv7JET0UlZFrXjsKEqsc8HbnljA2TCxitZX1YGcTg7xKQ3Vv1wGGzvezDarJa/RA/3
	clD00B9OrzVWnDMiCoz+/ItyOAqXKCMK/szmBV25ROOW7NZT9Rs8XWJKBJyT3vqLkdeVYi/23uxby
	+YaZjHqtwoRw4NnkISCXUUopFRqXPtkKTA+3xiKpX2eymxV9/TOsEhmY68zFEI0Qv47q/imvRfASj
	DFDMiGpBa23UZ/B5lxv8j1no504Nd02bU4ElS0b8DbK9dq9L3yVU5cUBdGHrAmtJLsFvMPQxOw+c/
	YMc84ccaMtmG9RmmAeYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7Je-0000000BbNP-2mND;
	Tue, 22 Dec 2026 21:22:38 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7Jb-0000000BbMU-3aRl
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 21:22:37 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so1482892a12.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 13:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797974554; x=1798579354; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OapiMPu/xyYFAwhl+Y/+t/L/Z/dGIcTqfMhOXMqMGl4=;
        b=X3glywxXxfV+WyNm/qeFdqlbV2WyIQ/gDhR5vX8rzhjeL0rts3cNVsJAu16Vvl4SPA
         KRytV1ft/jMt86LGJ5T2FQvorPgSC4R+kewfLhKLoud00tICAfHSE/8RyOdPQcAmXjRL
         MNKgKdWV7YdMr8aF6kmveOcPtaQe2bCVVF7lP8GZgTE7pc/e6ZPKrFZlq9DwS0SsMzRQ
         J9HEd3busTVrT6SAs2o/DrrpHEvy9nT0A2hFRJ25KucfBr+O3gQzpDdYevkUMGyBgdch
         5krDtLkyHflIvNvnA7ctVgdHGWCn8BcsmgWtTEN14TmlZY90G0+WxZPFu5xQ6sEGpSH0
         P6lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974554; x=1798579354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OapiMPu/xyYFAwhl+Y/+t/L/Z/dGIcTqfMhOXMqMGl4=;
        b=rv6vdF4zapLwZWibpwEFBx7+dVZsKicWdszNQwMr5hzKVpPBDi+ZaDdHO+yL96weup
         gLwj0QW3kiN8DomOJb05d5pBi3fag2d3VxEIisgRg6UeDrrVKBy7axBzP+3P9ORcqHb9
         T5szUddou//HwyzOZt6sVVQdWeP9LQCMk1qz5kNV+jG9vd+C+IErm+X9xPMJ5nSNrKMo
         uJxZqlZRsKGTJcQrHAgl3aBwfFm8f7cevvDqq/HJWMxg+k36k7r+RU/s6KJwDDpJKYbd
         na/Gb9vfANNd11RJMBhAa84uG1LEvtcstAB6xznNQL9EZP1dlbZUI14LSki1IXirr7q4
         vQZg==
X-Gm-Message-State: AB4q+uGJg7taANDSOPowCXegr/1N89YF3Ib2kmkqx1rtH6FUMkg7bD4j
	Z4edptvkoy0h7tZfBXsgzL7rV0EnYDGjJXwkqLR17Ojc8kOxglaj6lKt3sgmEueW/g==
X-Gm-Gg: AZFdTZfMv3L9imRw5no1sWvQq/HXWMnd2MlK30sFN+1KMeL+vJJFjYIzx34Qz+JhpGc
	pbRDvgH/fErecarKc0y6OK2DIQjl763zACson7EPZUXEy6vlkg6ARSwnVdevyU/ze0ZZqhPbIJq
	wZTKAHU9oMWnQNvR+06Hg2Y/Did1PD0gTdUJ91/+adPUfo9JSg/MdlwSQ8K1c/IK4pO8v1nqLtn
	hMhWdNf/fnEbGWUGSFxHkz5yS+8QcmBp+emq9XnbiDXAby7kvYmRiiCwh7tyMSncHY/5hP9IAHK
	DhuSOgPck9UGu8dhQnJj9Byo2bHqZN3MQyd4pKKleP6uLUh3TGEPixe3YtnzTRTIo9Gv9kmRLhg
	siSbMGHtwrBoI8m3Ioe86RXY/kYGRVO+0buURXcmqYzl1zFSYDlPEgPYpthbWoJ/EPKXUJbI1du
	GhEWdte/M2M6f6ZJgZueO7aN1u9A87iY2BCcHIbXkJq+gkvV+io2R4WlGe2ZnwTUnWru6WGAEs7
	qLaAtiAtSAm4abPvFXU8Om9hk2GO2gGiRPzyS6JhwsShw+t36sE/z13OX1VfeWpVdrOG+hTL38I
	HR4cXzLq02hChcv9eZ3Dfrs3FdHTJDojcUuIH+3TpKrbuclPxGim1mDH3Gwc3ym2tL9wpn5n1XB
	QNBFjYqVNtzK2tMbdYIwlvVnspyQ9aj2vu0zD/RtW8hVmcKu+aaqufGznj9sdyr/xf9LwlUULfJ
	6su4gx0VLD+nvlhG+fGeZVa9qC8Lrtx4RWycL2dDDXStvZLbuOPMCx8tbkq388bhYt2IbOM9fv0
	8dk53TfOkL3K+A+BhAQkCKNG7wiCMD5B55Ixo59IxYoZdIbBzUgx3QByK7YbV6gz7KCh+BNZw4K
	Vq3ub0mmQYlJ8tV4JKrRPyTWuar0fZ4=
X-Received: by 2002:a05:6402:2750:b0:6bb:2a86:1a37 with SMTP id 4fb4d7f45d1cf-6d2ff8cc233mr2286749a12.31.1797974553890;
        Tue, 22 Dec 2026 13:22:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm1006646a12.18.2026.12.22.13.22.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:22:32 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	fmaurer@disroot.org,
	baochen.qiang@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	praneesh.p@oss.qualcomm.com,
	kvalo@kernel.org,
	usama.anjum@arm.com,
	john@phrozen.org,
	sriram.ramachandran@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	karthikeyan.periyasamy@oss.qualcomm.com,
	rosenp@gmail.com,
	yaojiale02@163.com,
	quic_mpubbise@quicinc.com,
	quic_pradeepc@quicinc.com,
	quic_murugana@quicinc.com,
	quic_msinada@quicinc.com,
	aaradhana.sahu@oss.qualcomm.com,
	aishwarya.r@oss.qualcomm.com,
	slakkavalli@datto.com,
	quic_cjhuang@quicinc.com,
	quic_bselvara@quicinc.com,
	quic_rgnanase@quicinc.com,
	sven@narfation.org,
	lkp@intel.com,
	harshitha.prem@oss.qualcomm.com,
	harsh.bijlani@oss.qualcomm.com,
	quic_rdeuri@quicinc.com,
	quic_mkenna@quicinc.com,
	quic_jouni@quicinc.com,
	gaole.zhang@oss.qualcomm.com
Subject: Re: [PATCH ath-next v2 00/15] wifi: ath11k/ath12k: reset and teardown fixes
Date: Tue, 22 Dec 2026 22:22:30 +0100
Message-ID: <20261222212230.1376522-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_132235_918771_FCDA44F6 
X-CRM114-Status: UNSURE (   9.89  )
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 19 Dec 2026 06:59:41 +0100, Julius Bairaktaris wrote:
> OpenWrt's 7.3 kernel: 14 runs of a second firmware assert sent 0 to
> 20000 ms into the mac80211 restart for a first one, a plain assert, a
> debugfs hw-restart, and three hw-restarts with an AP taken down during
> the restart. After each, ath11k reported both radios recovered, with

Parts of this are wrong. The delays are loop turns, not milliseconds, and
my script fired too early whenever it repeated a delay. According to the
log of the 14 runs, the second crash came

- during the mac80211 restart in 5 runs, 11, 17, 36, 116 and 385 ms after
  ath11k requested it
- before that request in 1 run
- not at all in 8 runs, which had a single crash

In two of the three runs with an AP taken down, only the other radio was
restarted and reported as recovered. In the one that took the 5 GHz AP
down, that AP did not beacon again once it was up. It does the same after
a plain down and up, without a firmware restart.

No run ended in a reboot or a kernel warning.

Julius

