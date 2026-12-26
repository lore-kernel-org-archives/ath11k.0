Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DD7606A31A
	for <ath11k@archiver.kernel.org>; Sat, 26 Dec 2026 20:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OspUQ9gq;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PTZ3acfW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Content-Type:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3IL9KZg1zbRaZrcAxQs1f0YOmV7myfIkzDa/DwSgX+k=; b=OspUQ9gqg5KXFs
	SYSdJW7MXmedqTy3zoJmwUKkss9IDgAJypsFyYFmsv41h+J4F8SEPO0mwabgUVpB851L5dmBL3OHG
	o/YCmMaLzXZZl+RUyAwprW0fC0T1TP0HNjttK+8MysAQf0c9xdXDkf8zlBxOd2AfyErIDRENhyKtp
	LmZR50P2moTNtCnzC3bwJpRMPCjg8TM4UeL1CUvzN0cpeshtSStJfZjXGYDR+awVc0LLSDOEAI1mJ
	962FF/thzT0FcaNmcVwUM6+SaeAKJVy0JYcXdq/iVLR/Z4QCjoTnrQ3ZxNB2GcfoeyIYadW1EJPWO
	abK3V33VBrf1cMLazaOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYFN-00000000ALY-3rj3;
	Sat, 26 Dec 2026 20:20:09 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYFJ-00000000AKM-1XA5
	for ath11k@lists.infradead.org;
	Sat, 26 Dec 2026 20:20:07 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c598e30a5a8so594821666b.2
        for <ath11k@lists.infradead.org>; Sat, 26 Dec 2026 12:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798316403; x=1798921203; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3IL9KZg1zbRaZrcAxQs1f0YOmV7myfIkzDa/DwSgX+k=;
        b=PTZ3acfW3R+CNyG3xZD3380OtvDd9c2ECdDBArPrOqOThexJ08LMUmBYLYjizkJnEy
         qabCyzWz5VcDYkIPgA/LXCQPPgbnitkEbdpUYZF9lcXZsk4Hm0W+1yFP6gaaHcEOvZl1
         jnnIkuFN+HLrGocqM+d5sDF2DvM0xJ4j5c0Cn8HYr+T2k0YFhqw4LK+HcGm94Kum+zoP
         TgeAvi07Ym8b151Ma+LSptuKrc8FklPFpG9Pnq3mBh2rKlj+qzAHsuH+fnq5KKEqPJMA
         19QfZh6eJOn9FxSYqd8qa7RkxOXRtoyPUhSHvG5uxAhUHvxMmBdc0RQoysyPrYmWm8aa
         NsLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316403; x=1798921203;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3IL9KZg1zbRaZrcAxQs1f0YOmV7myfIkzDa/DwSgX+k=;
        b=U+U+Xb6269V3eXhhvHhl59rJ7lQCZDbqkdcqc8D9wR9Y10EQUM+LmWeB5Fy1BlDqyd
         0tzUWUXEjINOiKjMRyzddMPyfezPnWX9xeS6lwVa9DUU98k2gFlx6uBDLHAZ2jjKVPH/
         Q6L9bOKfelmJ70qvsDv9vCdKVylP1+uZo5+b1w3ShaDK3FPb8hVsP0wYl9QOxf1Smw3m
         WfaCGslqjlTeFl+K9tvNWfz7xxbit6uRXzmi+wKA7o9/ayWGIkIO4rzXM2pdthQVWhjb
         YMJ1rsGHx55aHic9LhdqglzkHgncUU2XziBC9kSlUTqqa1RULM2Dt2FvRNPkm7UPIGv5
         PhMw==
X-Forwarded-Encrypted: i=1; AL+hErHXyGK32bruxbkLVqQ7055LLWVn45PwEq4cL1ffQA3YxZkM/UuoRErkQGTohy/ThOmMxgdDnzg=@lists.infradead.org
X-Gm-Message-State: AB4q+uGlBClEzcgus1A0XmQZ1q/IQL+2rWY1nzqtQ2VQ0cygBKhULorn
	XOSWw2DtWGAClfDIkZNx6+0B1uquyjMw7HwfO8QXXNcWQ3cbKlKpYMiWkL90H1XkDw==
X-Gm-Gg: AZFdTZfNILN/kZw8MQ4YNlmb8yq/4h1dqS1SoFmYf9yCqhxoCZX5wIeQOHSPKN7GWpe
	2QxS9KEVPrqnjvpTkSHlgP4XneL1i0K+rPmxu01jI5zjG1WEkTUh2twCM4+AT8FMpMVKDTvMk8l
	NL4XwBbPiq9W3bJ/zYmyze5qCvP9N7DBLU8lYJASZ6qazG2ujM7Czv1/cbN/Yt9oNJIdlUXW98n
	i8tVVrbaxDQZ+TYJ+ayKlx9970xCjzoJnP3YTxTGGzkhNh2aJH9VUFyf7M1IOSZxabfUQM9QVER
	svBvgItqACkBpHfDOTLAX68NOZFbVV/5ZhENcZsR1L6/j0tNOM1uQRLt0JsV6R92vycafFBafRh
	FZLcJ1AHsn10Ia6rDhnSsWLsTf8CeXgjP4N/1NDawbQb7NF3Av1WD1F/UvDqtl1vVjQS/DfoFUK
	rA/U4psPH6mhNXKyXQyQQfUvhny8bNvefPqYAzmKpUCmr09z1Ny5L4kP3Yt1RIlpXS2dfBwYbuF
	EP0EMxegm5O9Uttl2xG1z8JD52zMMUMA1Q2PjZ4Mi/qq71uq4oUQKKEkcRf3NZAU6qBxy0efqt1
	n5hWmQFsFAKPejaDPIStQcg1HxWPq1mKi+2/feO1fW5iHLP5/AQJC0++X3zbyvfOpi87A4E0/xU
	8JsukbRNnfaZJ/T4rUJRbAIOk1jhYJbfqiqi1UxxPI/XZX4u9lsVh7YOVuhWhuK7zWjZxMERcK9
	PvlssCDBn9Lmdmz+DgI+cGyp0cns00BkiEROahr0StZ0hpcpFJHAnXaIgbU44aRJEgUKu7e4gfD
	Z1aP8SwNNTlsyPk54RJ3+AZTddnDFyAUknRAyCz+fYbyrOlY0cTG6W0sTF/e7wDbDSSob0UU4nV
	gsHFcGkN8Gopu/vqmnTKLvFOtJJy6zSL++anZPYfslWfZrBdlMVULmOEJ0rzNAx8Y66BapFB3GQ
	=
X-Received: by 2002:a17:906:c10b:b0:c55:ce7f:e2f7 with SMTP id a640c23a62f3a-c59ea7ef541mr933051466b.13.1798316403509;
        Sat, 26 Dec 2026 12:20:03 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec4fsm629176866b.74.2026.12.26.12.20.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:20:02 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 0/7] wifi: ath11k, ath12k: channel switch, radar and cooling device fixes
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:20:01 +0100
Message-ID: <20261224-02-1252274-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_122005_421960_25A5DDE0 
X-CRM114-Status: UNSURE (   5.43  )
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

On Wed, 23 Dec 2026 13:21:08 +0100, Julius Bairaktaris wrote:
> 1/7 and 2/7: a radar hit that the firmware reports during a channel switch [...]

I withdraw this series. Too many of my patches are pending. The radar
fixes will come back first, the others as part of one bundle.

Julius

