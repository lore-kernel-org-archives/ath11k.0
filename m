Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC60E606A322
	for <ath11k@archiver.kernel.org>; Sat, 26 Dec 2026 20:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xHyNE2dE;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xxq19JH3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Content-Type:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aCGmLgRIDTTDTr1aR+KDHF57Kfybez9BjHgKEncPuE8=; b=xHyNE2dES0k9g5
	4+csVY/RvR+8GQSVmj5LSQ5Sul482svASJ3LsQIRPGCiajynAW1ljW7wxIRF8LdjSEk0OJKAhVr5G
	1cfdysJ3UVx/CTCVof3KN0vkDwuBn0q4f9spl5gRtiVpqR2tNT07TvCiCpteRM6b1rvz86YIt3kxO
	4Y/8bDEZlN89cAqWl+jxUF5iJpyvaZbgObBgvKXv5g1fnmCTPfRlq8k1JuQfsTgvLI2eMFUxeuy9L
	5LaLoxgoliK8wYb6Sbcz5oNWL6NWCnvmUEDHgSttEeFjVaiu7x/O50LTm6oj9tF2zq1/+1YggTf1/
	yWEKhXp8G6t78PZOFToA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYCG-00000000A3n-3HbO;
	Sat, 26 Dec 2026 20:16:56 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYCD-00000000A37-1PJO
	for ath11k@lists.infradead.org;
	Sat, 26 Dec 2026 20:16:55 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c55abbe80d3so613975066b.3
        for <ath11k@lists.infradead.org>; Sat, 26 Dec 2026 12:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798316211; x=1798921011; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aCGmLgRIDTTDTr1aR+KDHF57Kfybez9BjHgKEncPuE8=;
        b=xxq19JH38b8wWu72Di16AGcBRlZsf2MfGF21x3/nj3EaTYIWbkdsM/zhYTS4VIUU5E
         qymWUtOtyIFYqU9HN/hVnDDY7wXgZrIwAeKUAR/1npsw3MgZ5DZXuShX5TT3k24dVU5I
         kevBmVLsN91HW6H1hfVwlrkj9LlqCH1d+BuAOJ4t587Di05qYKCV8Mpm1ykCGgzKn1//
         CJ7i7KlNGAZ2uzn/DTOEuH9/IWlmc5PrbZvrYb+WA4HbnWQRLyaiMd01nfjQCaASUAbq
         dAS2HV5p2UVQXZ/7u+EsOkE2Q52NTq+RopMrSpVWsCfko0/+rqLB2yo/dhmHH1t/gGpf
         zIrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316211; x=1798921011;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aCGmLgRIDTTDTr1aR+KDHF57Kfybez9BjHgKEncPuE8=;
        b=vU/vnqL0uR917tw1HBj/ADncVYjQl8mdW80HsXy83QBz2efZoWffamsVxqlGWU6Tox
         7hWZ4Zw6k0WXzZOt5DeRr6zx2acMM3uf9Xju4Ein/E0Saj9W6mOHPklyYZvpptfG3Tt6
         JnbP4ic+edKIOV5Jb6Vn8uheE5n5j/ep+ZpSWHcTNr/A38VbSOS79WgKpnOyauKydv+I
         KPfB0LizaHp/aYlU72T3gmCrzqXaw2Qxolq/l17igcJxF5uiCizS/UTZzwPh6MSe4UEY
         Aa4sY1VRicEJe6aIUy6TxrkFVAF7UwxzhtTtgqPhPpuOrmlRyQMLv/Xhyxu7trnCJL2l
         eIDg==
X-Forwarded-Encrypted: i=1; AL+hErFFDrKSzdCgH/m1nz0GTA1yi3qmjWaTXZo+1R0VYbmvYriOi+9EC81coLKoh/jBKe9T1h9HdiU=@lists.infradead.org
X-Gm-Message-State: AB4q+uHEqdyMtbL463JRgWvqFtkqEbC3HWgFcptRYOVxJPGcFivtdBCT
	TwIQmufc2cNBNoDBCqiHISf70XlUgHgOD8OCIkFHZv1OvUxB3jRlqxL2WG7sTLfHzQ==
X-Gm-Gg: AZFdTZeihK4eMVy6HxZTUxOB4Ggg7PqrB8orABTnM1qj2e9w/njzaFtT65EYRpkSZP4
	cNTPIdYe64RJ8jfVCD3XtyWtzCLMGuLId6i8fW2MTsyy1p4ojCipZg9c9wgR5nXtQuG8536Fv4T
	OjhYRcs2QKe7Bs+7Rs24jkIj0P5uBUIqVgODd6NNfDcLWB+jHv4MQj1lRpvVsu1vW7RcSjOWHRh
	qFbLx7mfSg10IApq55/ZX552IlvNl0JMwY0L36J6Un7b8ngM2G1Osf6gWpq7nehqNX8Ks6iW1ny
	8XuSaGF2yQX80f4V8GIiIcPW6tKTx51rcXHKQ7qgB9LR7PBiVHsb1jhWrzSEXcr22UW5mpu5oUO
	JoUis3FL7FbPSQe4BWTvVo43MB9BdfP2UOk8GqCCLn6YhSAVX7yi+yXPm2nFv8HnUhvy0nBLW6V
	OG6k6O6ENcKeYvGDdqsDvl6fQRphawWKBh4RjC7u4VnmYWoweVAJXk9fD/Ez1Om08qsLSonap7P
	2TdzlWz5NoyrhzOwivmK+ZarsFDlsZdP5mnss8A9jZgzUkExyp9u3n41Xo3bmb6u9oJkNvoB7qp
	X7L3vHit5Z7s2N9IoGiaGUCxJcmIfCAZJcYsSG5qlsrpUTdEdA7ds7RuoHAzLQHLOrr8wxb4rUX
	Rz1kHPS9A7wYsXVeZR4nvXMvXiH6ToQ0hG2+sh/Zvn8HkGCUUcuXSrQgznenmTT0absAOq5bQm1
	wL7HpJJ91UheqeS7coUWFBRYjHWaL8w74yIs6Vm3biqYr55f2p7a7vYVDlDbAOKxcJbHhFBKiJ6
	cGayJE/x4iwXvqcwDwhkkRSqn5I7DYHNCLWfH/qVc8kFPjwLRWpUs3cl3Y1Mkvh17+uTANtfsad
	rwfv2o93BQoCleV05nV8qWiPeVk3wg8acQJ3PlvTuVT0rYUgWHGJf/U0bhBPsNDHCMWybK80btU
	=
X-Received: by 2002:a17:907:940f:b0:c56:5714:9b79 with SMTP id a640c23a62f3a-c59ea82bfd7mr930538566b.29.1798316211255;
        Sat, 26 Dec 2026 12:16:51 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec05sm633983366b.76.2026.12.26.12.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:16:50 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: lachlan.hodges@morsemicro.com, linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next RESEND 00/12] wifi: ath11k, ath12k: HTT statistics fixes
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:16:49 +0100
Message-ID: <20261224-01-1252289-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_121653_397387_88B0678E 
X-CRM114-Status: UNSURE (   4.14  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 13:26:50 +0100, Julius Bairaktaris wrote:
> Resent without changes.

I withdraw this series. Too many of my patches are pending. The fixes
will come back as part of one bundle.

Julius

