Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A335A606A320
	for <ath11k@archiver.kernel.org>; Tue,  1 Dec 2026 02:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mb9pUHqn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Fptkn4Y0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JNsbGrsN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oBRCiF9z/HUKajrFCoFQar/144QzD/URGpU0wM8mBUM=; b=mb9pUHqna6gWfP
	DuNOhAU7l+xpV913WnIFHDEuMqDZR0id/60LXDOk4Fzx4umjm+RvI4E4THjEimUDjFh9QnwPpchj6
	7enQan/Jz+fQ5ulFAJHzZDupCqueOz9fruTGYGSy/RvmhpzlzpHXUYduu2hhsqJ6p1mKIrSbYGewQ
	s8NwriDTr7UsoVKujEWa4vjQKzPwwIG48ae08wAh9sQzmj2qa96w/++s19GzS6nZScO1/9Z+pDuYt
	N3VuDA5cS8khkOGThiz74CCFyGT0ipjX8LZ4DbaNmFOqPLenZKTWUt8wSyZSPM2aqIGcTms1LZsyt
	nZvSgMjpnl1CDcUKhAPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDbP-00000006KOd-1MOG;
	Tue, 01 Dec 2026 02:28:19 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDbN-00000006KNr-2WyF
	for ath11k@bombadil.infradead.org;
	Tue, 01 Dec 2026 02:28:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=oBRCiF9z/HUKajrFCoFQar/144QzD/URGpU0wM8mBUM=; b=Fptkn4Y0Uv61zKXmyKF9/Q8EyP
	H1D0QIcxvtYLXR7YifxcPlKo9LMb7H3UvgtaCTdIQlJfcNVbrbRnLdsiflAZEes0NyrF2bShauRAn
	b4bnjKJhmzHd4eFh0ZzTQe4RQhxBEtQ7ysfIHIvFdthCUxe0wZabRLHAWenpf6rLZLjaTeQMPl77i
	tPGAVdcsoNMrmm2MYubG4W2x7D6WGQ1gRLzVmEHcpWlxFnn5/Qn8/6J9QiVZV3eVX2LDqtSr25evv
	AfJL08vF0LjgIF6b1umt1N/IFWCM8ruFQs3dTaAz0LahbPgEL60pvrCdd2soszoW6HX6BZk7rCD0B
	5j2NnXrQ==;
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDbE-0000000AZ6u-35wG
	for ath11k@lists.infradead.org;
	Tue, 01 Dec 2026 02:28:16 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-386d1859e1cso5281342eec.0
        for <ath11k@lists.infradead.org>; Mon, 30 Nov 2026 18:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796092086; x=1796696886; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oBRCiF9z/HUKajrFCoFQar/144QzD/URGpU0wM8mBUM=;
        b=JNsbGrsN2h488lRnTTnRxvhWM+DQXZ0NP01BX1l1UWLsyMnID24GEIrjUDumKp1Pu4
         sEduEx6kjS7gwGWRWvxQSersgIRbySXq3ktgMSDiC4XbkeUsXVsDdZFKbWAtsxnLUFW5
         9+KdNC1a3nPhzEUL3PrJ0M7y4NuxzTfRqqClMU8EXtszdlhziQzqHJO9ONSjtCzXTgkS
         w5HWTcSlCyMatbf3bLFUP0YVrGjroug29kkmf2dOXKlUSiwaZU+dXaFcJCuofuErbK51
         6yF5vxL/Swr4i0P31cqOryvlCMQMqZlztBuf68Jd56+SaBXGdqDeBkxc4eP+b5m3b30H
         EVyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092086; x=1796696886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oBRCiF9z/HUKajrFCoFQar/144QzD/URGpU0wM8mBUM=;
        b=2H7mm8EdaY9VwZ1EIlJAVtpmHiET85qg/jUDCVl/ykYTs57ixCyhv9NUjL/jvnSZdc
         iozaIUx+bMrIRWHAiYeCAiAFj/C7IMxCdnr/ayMFo9IMNbvbadYhJ5hQhsKJ9FLRNmO+
         JDcOYOq6yZr/GXNDlUPKlAyBHcxAHZ6QWXbBFS6voFafyOvIS89SKrOX5uyGHSdFuuHQ
         EO7ruS4vILdBz31UvFxVO6MgihBe+s7qDXtqragb6GCzt6uDQL7VOOP1AO22KM210eGq
         1hnk9o93R66sJxl6hokND6mqLk1zFhGUZaK3R2rSgsiLPAvi8Zie31X0s2He0jK5CLrl
         bqIQ==
X-Forwarded-Encrypted: i=1; AL+hErEXqpmAazUkqJdHGtQP4CqzTJRI/DsWM8lnkvSCmMDXNAE6khKGokCUq9bV8IFmFjC2VRya9Z4=@lists.infradead.org
X-Gm-Message-State: APuU4Z/BR6CDW2SByON2Abgs323bm+3+47U5oNr+ltQtpsp1B1wVnTRA
	LV2BxgabCR0p0Cm8M795jkrO5w2/zQS7FjzQ7qSjQsZANbHfs2mfn8Tz
X-Gm-Gg: AZFdTZe4JzCK1wQqtwBSWPZOL98ka9LjQFOzb6S0HeEP4uy737NDR9GjjsigEpafa4P
	ilPIR1lDCdiHLEpKFjQZuMyC6oAZUoxB+aN2SOBWwGokeBq28Ssc42raUZkoBiEWHkGN+nxJlOd
	wD5shTYVVNX+C0y0v9WPCEfYTedNingvW5yiNevB6c/P1JFBd/VGO4cQKS2+FHiVC+uBCbMybkP
	oirnn9GoC7lpu9qRi0KlzUW3X933UiJrJSMo0wNJ8CrgHYhrj7FPxJrAW/m2+KAS3fI11dhEBWw
	BkgM+hycz5XkwXfB27UfdKkF2CmxQkc7O5FEDzUfBKHph+jJ0dMW41ydX5v8kWjAWw0BBIBStxL
	Ar39Oc+uUZuh/RSALlKVYEj5ogcLxb3vToHr09kVa2sGUVGvASe+EVPOSa7HcxNatMhXaNK2kE/
	k8XoC5miDNxkVLn5N9idS4jCSKBRaWMAUbX4WkPPhV8SnCl1arRvb0x479tlhr3+CS+jWu35SaL
	7dzn/xhYNKMMq1cEKVLcBnqND/C0EOLI/2hnNDp0/dadY8GRZfeyDeTY75+hcpK+LIGH8VC++0Y
	sOjTci//2Y3K6Tl0f5+XP+WLp5c9FsxjdmMZ1zl+e9GuLgE=
X-Received: by 2002:a05:7301:6782:b0:385:2ea8:aac7 with SMTP id 5a478bee46e88-3852ea8d7d4mr47972312eec.23.1796092086201;
        Mon, 30 Nov 2026 18:28:06 -0800 (PST)
Received: from henryzhang62-XPS-15-9500.. ([24.7.106.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm116478427eec.24.2026.11.30.18.28.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:28:05 -0800 (PST)
From: Henry Zhang <henryzhang62@gmail.com>
To: stable@vger.kernel.org
Cc: Lingbo Kong <quic_lingbok@quicinc.com>,
	greg@kroah.com,
	jjohnson@kernel.org,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Henry Zhang <henryzhang62@gmail.com>
Subject: [PATCH 6.1.y 2/2] wifi: ath11k: modify the calculation of the average signal strength in station mode
Date: Mon, 30 Nov 2026 18:27:59 -0800
Message-Id: <fd768333e7baa5482f4bef84e7137eed5a8b2ed2.1795996801.git.henryzhang62@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1795996801.git.henryzhang62@gmail.com>
References: <2026112814-habitable-falsify-b2ab@gregkh> <cover.1795996801.git.henryzhang62@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_022813_616401_198B6CCC 
X-CRM114-Status: GOOD (  10.17  )
X-Spam-Score: 0.1 (/)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lingbo Kong <quic_lingbok@quicinc.com>

commit aadeee47e9d7ae98f7116f63fa63fcceffffc65c upstream.

Currently, the calculation of the average signal strength in station mode
is incorrect.

This is because before calculating the average signal strength, ath11k need
to determine whether the hardware and firmware support db2dbm, if the
hardware and firmware support db2dbm, do not need to add noise floor,
otherwise, need to add noise floor.

Tested-on: WCN6855 hw2.0 PCI WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.23

Signed-off-by: Lingbo Kong <quic_lingbok@quicinc.com>
Acked-by: Jeff Johnson <quic_jjohnson@quicinc.com>
Signed-off-by: Kalle Valo <quic_kvalo@quicinc.com>
Link: https://patch.msgid.link/20240309121129.5379-1-quic_lingbok@quicinc.com
Signed-off-by: Henry Zhang <henryzhang62@gmail.com>
---
 drivers/net/wireless/ath/ath11k/mac.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index b4b977d29..e626435cf 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -8201,8 +8201,11 @@ static void ath11k_mac_op_sta_statistics(struct ieee80211_hw *hw,
 		sinfo->filled |= BIT_ULL(NL80211_STA_INFO_SIGNAL);
 	}
 
-	sinfo->signal_avg = ewma_avg_rssi_read(&arsta->avg_rssi) +
-		ATH11K_DEFAULT_NOISE_FLOOR;
+	sinfo->signal_avg = ewma_avg_rssi_read(&arsta->avg_rssi);
+
+	if (!db2dbm)
+		sinfo->signal_avg += ATH11K_DEFAULT_NOISE_FLOOR;
+
 	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_SIGNAL_AVG);
 }
 
-- 
2.34.1


