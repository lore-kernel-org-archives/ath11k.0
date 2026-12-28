Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5DEE606A31F
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 22:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B3vuOcPe;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oyMVrTAJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=06nFaMg9xTTwHw42dlpQzm7etxaVB/vw2B2ENuvNkVc=; b=B3vuOcPejfhBCyk7XkSwn7rjHD
	YOTxTmJap4BVkgzk/d+3hJHWgHAAv1sF0k3rO398C8/QNHhmRVVdtSTPEy6gMlbFn5I8HG7pEMBHw
	n4YgQfn+XCNrRlxBqEwN5LOIu17fwkMe/t0wHuts3pPMyyzmDWpdnl5xQZcC9Mqp6RcjljouBr6G8
	zmtBI0eweAEz0kdsf5Ii5QfegNUPXShhGjzymvvT4rxrRzOfjE5f0uU3BK8p3cAZUOdg1uX9RUi2d
	mVlJfTiJrNieuwolXg9ALeEWT9WoOH/ESRO7LGQawek6h+nVOhOilXPjO+wmtik6+LyYroaawyrRJ
	eFjbSYXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiIuH-00000002yo0-1nrI;
	Mon, 28 Dec 2026 22:09:29 +0000
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiIuF-00000002ymw-1Iy9
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 22:09:28 +0000
Received: by mail-yw1-x112c.google.com with SMTP id 00721157ae682-8b4d26094beso45474447b3.1
        for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 14:09:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798495766; cv=none;
        d=google.com; s=arc-20260327;
        b=UUt6MVxgZUQzQIHUYTWVvO68xegfLr7k3dMt68oBkGyJ5bnQF5V7GVOziM5bG70b+O
         Su68b+jL3dn+hD1L8AxV3B5AfhM9lt/DduELj4X67EH8MLlvUW+MoRwJFqK5QvhgmuB0
         SoaKo9s/a7T9Woa4uyeo1iCKodtwLiD+UiBSbM3LUwLjyDqeyRXBa1ey4TNRhuN4wWzT
         NNmeVoKA59fuxKQlYgqjnQdKBqjLQ5ZM3Jv+j1hZ+aElHChI7Cs0OESC6gB5OHSuBH3b
         K354BgmamMCrCaACfyxBKfs+WurFdz5HcMbm8K23tGQo91SuaXMAlwKNO5a2pGFRgs3t
         uA7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=06nFaMg9xTTwHw42dlpQzm7etxaVB/vw2B2ENuvNkVc=;
        fh=fJkT9wTjirIy8egyuIzh6aQ0WxDacfBD+6OFvWoRclo=;
        b=j7b90wenHy1mpZUbvJzKXVzeiTi08/pGwp15tqVxJHHvRTRh4IiTTFFNaPaGpA9mXX
         2mSLXcwRNHjp6eiKq5AnuETDotHcIQg4fAoarH2imdDDRYa83opXuCTZz46gFDM0mkkb
         mcPeQ8FbJm+fHPCLS5MNaIE5dB0tEGtQcGd/STASrvecVtl/vaUKptusmQfoCRWEHW6m
         4R7LOWb+sihHAll8yb29ITsrs2qTIHVfYNyYn8IN36iL5LWd8ATGMCsVScgBCrZRnPtG
         1zwOHk9n/rrRZUaEvyhTco9wik6Ym+outj2xDHBIVV2KMJDz12CwoHMP6sIxUWNiI2x4
         szLw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798495766; x=1799100566; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=06nFaMg9xTTwHw42dlpQzm7etxaVB/vw2B2ENuvNkVc=;
        b=oyMVrTAJUbmL/vlNj+oxTIHd88dpamkOvf8ClX/1dt4NjwLdAkV7M4JEj7j+DfP7X3
         /4H8wwRS34+RidS0qTksninntebWVXqthWTDMi+/KSgPpLVlxmHSBa6JUYJHloths8kd
         uJZ3XMMBUzGT2mi3f1m2IC0jMEoi2KFj922ptivU2SZTY/GSZtoS6PLoYKijbiIFjM6b
         bn3DfzP+pNZa/tHJEJSqT2VueUaDTNetQO7FguJ08c4Agr1OkIdnC6apauDIZ93gJxQz
         N6DnsUCoDfT8m95WRdz62g8HaStDBcSnpWZybQvOaS7v2CW1IhQATw3uJ/Cz1R8Jp/Z4
         yu3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495766; x=1799100566;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=06nFaMg9xTTwHw42dlpQzm7etxaVB/vw2B2ENuvNkVc=;
        b=WIrGCL1lVTgt76/TaBVcwNrdqgOpVMiVMtKGqzvqwguataMPXXnhRmDjG0e2vEX0bV
         5jAlQBcM2EPXm4qK8XZ3EKOwLfsDWMIyUkqum1bE9Jc929sf9QKphZkuDthFreG8df8y
         FAvzrHdV8QoxU30KbXBJYDiXGkSal0pYAM6BJZBS3PF7vh8qSNmlBGH0OnQBx8j9rRZp
         JTFqsW1/LAvYqHW5QZyxlrmgNreH8//i2BixAq6wFGSoN7+hAxjOTi6IKGZd/i0epi5T
         jkvsKMkEdWW/OfJ/fuaYdB/4vK+U/ZV1kxl+mTn0g4JjaqLPVFt9MLDknzgtja/qspO3
         7RVQ==
X-Forwarded-Encrypted: i=1; AL+hErHuswg5zPo9A9eMTKSYNQbU1LzsOf3bq86s9WGgCLuaojRswSIcQlUK/HB+8pa4sqjLfpaTCVA=@lists.infradead.org
X-Gm-Message-State: AB4q+uGyj2VSCF3/gaCWQFhbG2QcnKTicHYPTxEFgVL+1uiy3btpg6jS
	EFX8/aWbjb5k0dCUsXLYv4AfQydmcAlJeaZeGjtD90roiSrBtlyHKXibcbFyWZCQsh1VfG9nRHK
	6mN+ezhgNDuaIAwfjISt5jizLDE7ysdTGWj5i9mv5
X-Gm-Gg: AZFdTZcAeuekKs/7cFgy7zT1c1rWnmuG0HVv17yqrwRLWpOSQB2raWVreMR2LQUxK2i
	NCAyTiJWE4ouwYuBeX7rx/dI3PuTyrRVIQ8CFFPi6+sovWHX27Z9p0JLWauoMK0ih2nYbb2vG/A
	5xcwcRFqz9qpZyxJDxRzFCoqPgCj/UcrcS2J8CTEMbp/AlLp4c7Xt4EaTjDP10TkNGhLnroRgBg
	XG8f5Vg8sq6byKPdDgZfnfH7k+1p/n+jlJqibbjHpgCio4Otb8exoVKJ3e5NQIJf7ddZaPavxt3
	XlcmIsUDeT0kXXCxE0M96kkvIeWBtdH/ljYLJDAwYJcC0E7rfsRM8ovohgxCY0LA+sckgBA3xrj
	4/IRV//H2RH/Q15d2TWKOSfdhag3xxfwgeCdQeBjlo7dVXXl4+myWkSVxBjuYq2GhB2s3zi4DdZ
	Y/frC36lmFwieerh9el9+ABBnEVjzXvZ5rkQJ4hlECLtZckDGODM52qeCDFcAUXFCJCHVVdx7cT
	FrUKasKjY5bsWKxQ2uFfWFUiYIXhm4qMYsQAdMWY6hVTBIt00GaMG6g4Iva1qJNDW/RkwyQM2+8
	GXWUZFYLKHtzci8GL3VTnmldRxb47njuHVAdWejhxfeDFEhi4tikhb2TotTX5YyCmMnzItjwcjt
	58igtkPIBUO9X1rt1ZMbPsnym3NneGnvQIStpJ1OumzxPgajIn0VA
X-Received: by 2002:a05:690c:290:b0:8b9:4ad:6307 with SMTP id
 00721157ae682-8b91925a937mr70433247b3.28.1798495765692; Mon, 28 Dec 2026
 14:09:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222192245.297995-1-julius@bairaktaris.de>
 <20261222192245.297995-2-julius@bairaktaris.de> <f446edf270ffca81de3e4aef0b67e41d327c09a2.camel@sipsolutions.net>
 <CAC1t37+ceh1hBhGnbtiLtS7R54Paa3fXm0gv9dpr1rSb+j7S5w@mail.gmail.com>
In-Reply-To: <CAC1t37+ceh1hBhGnbtiLtS7R54Paa3fXm0gv9dpr1rSb+j7S5w@mail.gmail.com>
From: Julius Bairaktaris <julius@bairaktaris.de>
Date: Mon, 28 Dec 2026 23:08:48 +0100
X-Gm-Features: Aa3M54pp4FeWfWF9FVEItfxM_CU9AIHod4LNYdy1CWYJCtC8ViyCAqz098mP7wE
Message-ID: <CAC1t37LnZj=avDpFyORDorcaGnUUrCZvV=j9Hb4onLsjppqB-g@mail.gmail.com>
Subject: Re: [PATCH wireless-next v3 1/3] wifi: mac80211: count the segments
 of a received GSO frame
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
	jjohnson@kernel.org, nbd@nbd.name
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_140927_359374_ED0F640F 
X-CRM114-Status: UNSURE (   3.60  )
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> My ath11k patch merges TCP segments before mac80211 counts them. In an
> upload test 14.6M segments became 1.36M frames, so "iw station dump" and
> the netdev would show about a tenth of the packets.


I will change my ath11k patch. Please drop this patch

