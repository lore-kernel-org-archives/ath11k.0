Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B80606A322
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 20:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qCbUGgRE;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vTQ6+pT7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+mVgRYWajKV7HsGf0HViwgjW2P5gwX0qZcqCS1FLG9I=; b=qCbUGgREOQEbvb
	XNHWdruvUAKKJzrvD3CdvMFk5PhdLwztTTFmT652Hx9lHJjHZBOYIKMEwIN9cvE4RtDOct67J4Q29
	FZPlBED5n/0EhX/g/fwl/YxH7SYVMQ0ExQC0Pk3ZNyG+7/v6IAFxEZkm5T/kEtRUKPFNliYobZVVY
	OSxNvxJqliV8ILMAgQYpyKZhAWhTdbewDAfw/01bWC8biOjaa2jLBzF6+9EJDsgDaHNpylgjnisrx
	GHZ52k/yfseiD1ctlK8rM/Z74ko4m+QXsWjUBOI8SSiFlbKoHwTMC/F1jX+gSyINiRexnp1vECKj5
	r7/LSKquKR7IsORTapbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJ8w-000000043Gz-1Qt5;
	Sun, 06 Dec 2026 20:47:35 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJ8t-000000043Gf-0ZKU
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 20:47:32 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c525b413cceso430097766b.1
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 12:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796590049; x=1797194849; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+mVgRYWajKV7HsGf0HViwgjW2P5gwX0qZcqCS1FLG9I=;
        b=vTQ6+pT7oRZx/S2vior0qvyQqaoTkG/Dt1BZdQ1Gqk81/0ij02h4p+CJ9hDoyrLTwj
         aprsczHPGWjefWuYp/CGY4D6YtkiovHKuqPnFSrCBKZcTmR5TM+RruCcIYZWxJMmucHD
         vjOe6HUcjQWujrRYGBSBrb+/sJNwbvFKWWDVV0NkmvCBgkmdXPac7TlOOD//Zw96+gkn
         zrjDUg7vaL22UhbdigQUJJaDg5RbeHXwIeYGs/9gDVl9jYW/FwSqwG8R7NgkOAbH0Ibz
         p7P84txtXhnrOovyv3O55XzHLzO6TvmvkXSAw4mB3RKohKjKX3SUN+06B7ceytMJuack
         aKkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590049; x=1797194849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+mVgRYWajKV7HsGf0HViwgjW2P5gwX0qZcqCS1FLG9I=;
        b=Dt6m4z7MurQm3cLdjL/za+P81IABHEelw9V1aLyaaUgyUntpGYAw+k42LKYjePAra/
         Iq34Q8RXU7g+C2zTP198iKybflvgOEj/9fAhilKzeyHYAwHmJ4ym6ff4IZLUPn2UqoRx
         MuPATHCq/gnCAYdCd9Xy1zbH0yxC1rqUFWQsQ0F92J0daI8FXF1RSPap+ri2QIf1W+1O
         /VOpWWJiL75xMKeq3KDARBH8S/ofIyWls0DHAr1PnIVr3NNijADpeF1H2UhqWWJR5h7Q
         LKjXAAAltMo1A8577RP0Cf2zLQKpIO52eSS8regdQC2YHgf4CcIDwp2myZ6yq/SADZuD
         xZXg==
X-Gm-Message-State: APuU4Z/m57cIurky5Ie5YCkurATzej2bt88NrtoQkuIyA/ghgw0SKdKo
	O5bTe5/04Hni1XT23/ADqB1xjcOPA2OokZvjIbtnFvrrtjhM6WeHNeXJLg4iYmT/5A==
X-Gm-Gg: AZFdTZcS7PeOLEzYOisFBBBbCtONbPNTuNRrDwe4WXwDLV3GNisQuot5fxH4O+70pP/
	zOQiaON5I+dYpIqheI8f8yP30OJ2w1bRoKWGrypsQ07ncKA8+CenjIf4ZVOomLDsnsTZwj0vuen
	hxlTwG/PWK2pL/9T3670MweWcCSp9UrMD6Ls7lDDTtaUD8OQ60pfp9vZBEnCFZBQU6+H9BwBpFd
	4WNLbKfhdZIQGpZt237OzT9yV4+m6JX27JDi6TJnA6lzYX29WkayMWGxxsGkbadXxGa++o6fud5
	QUKGBOeRaJZF2ngDayGdtfWzeGU2BExuvquLF7JRpQxcO2CIiyAaVM8Kwx5lAp1Lg9w8t7xhhWE
	arZuv++6iAC0tl+3G30X4TDlyEvbQ8TO3HaOrfi56VSQjfEmvYO6sH9TQ9yPGmHA3eq7yIeFvEi
	H/3C9WxVzUjaB5eUr9NRT9TThGB7waNNj4Mvr520YMzLhURwuh9psMncLx30AGMcUBan137iW9j
	Vi7ikLXoe3zqI1lm6VQ9BdL90SZhuLYvvWMHB/YuV9/61m2Z0E/+OBKbo0iE4zqwoCwO3wTeyr9
	qd7KU95gkVhuAwQJA5Ghe6InIa6bA4G2gNLEGwIu2wUz8LxialpFPCmV2p27eLvJGAumBmWS6di
	mABAgFSYmpBzJZu9VBamIm/KXgOXGwKBPV6UMjOcxjsRYxUosLjlLJGxWxSeaRal4wNylaZv9ko
	tfTvmhBXR+W4hq9KKO55IunETUF6uDKkH7k3sptfgOtAhRntPAqn5xopVJbqecJLQDNMUbaR3OD
	wRgDWujIsFgx1HG9BpbqRJlX9gl2w3n35T5HgjA85Y+4sZ9mId4tVTq+hQOfz9Gb5ZOoOZBDJvS
	/h90XB9mg3iNQj8zbOd3LaSdQzRYakzFA2CjOVCpDDs=
X-Received: by 2002:a17:906:d555:b0:c52:490d:70e0 with SMTP id a640c23a62f3a-c526264b8f2mr498016166b.37.1796590048942;
        Sun, 06 Dec 2026 12:47:28 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b5bbbsm372101566b.36.2026.12.06.12.47.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:47:28 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	kvalo@kernel.org,
	sven@narfation.org,
	john@phrozen.org
Subject: Re: [PATCH ath-next v3 0/2] wifi: ath11k: do not fail down transitions of the station state
Date: Sun,  6 Dec 2026 21:47:27 +0100
Message-ID: <20261206204727.712868-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261122150811.3135445-1-julius@bairaktaris.de>
References: <20261122150811.3135445-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_124731_475933_C7F71F21 
X-CRM114-Status: UNSURE (   6.94  )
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 22, 2026, Julius Bairaktaris wrote:
> mac80211 warns when a driver fails a down transition of the station
> state, and ath11k does so while the firmware is down. Patch 2 fixes that.
> Patch 1: with the firmware down, a key whose removal failed stayed in
> peer->keys[] although mac80211 had freed it.

Jeff, the series still applies to ath-next 68963d5cbe90. Is anything
missing before it can be taken?

Julius

