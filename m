Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD98F606A32F
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 00:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b/3vX0lg;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tI92636z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9FkOyA9Tei3lm8FVhq6stKBkpmDev2Dy7zRlfJIoGg4=; b=b/3vX0lgODdZaQ
	u+sI+UfD7PuH1Pvuq21/UcTyuVOcHeo8PXomJFhCZe5GjDfpc6+thJBXguvY65an/Y9AG7iaa4ETo
	J1yskz9F9b+t+/5SdZLBH13Q6vC88skvaYDMzlwLdcwWhmOkt6gXvzYduf33kqTP8sFqk9ZXOirnM
	CCKu7z6msoEQSAPUdokrtkevv8wd6cs3zLgHBgyGS0+5pEIS7afv7oVNVLhhl2jQiaXdiIMXsjaVQ
	gVhKJHD1pOqGviXEqt0Za953RPAA48/dScE8BQNfgMLq2yYJPeU4d2brHSQXlpK8clUy1rGQb+IMf
	tNkrhMr/stFAMKtqN8qA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa0JM-000000033YG-2Mmd;
	Sun, 06 Dec 2026 00:41:04 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa0JJ-000000033XO-1qyg
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 00:41:03 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c5235be7be9so329009466b.2
        for <ath11k@lists.infradead.org>; Sat, 05 Dec 2026 16:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796517659; x=1797122459; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9FkOyA9Tei3lm8FVhq6stKBkpmDev2Dy7zRlfJIoGg4=;
        b=tI92636zLl/FEQwaUdfk52SHtDo7dDh7EpDsBAQC0XmyY0FlUdCWk1UDyYGrluk5ic
         TDI+lz8Kjhfn0cigWN7OkkdE1NeysCguUPLpVTT36viAunq9T9+dwi4Yv4LKCjJ1Gm/1
         3GB/qYcmYUHpiXxj5jpuUniqWdoLSdqjFkcz7ExCSbXQLBLxd+T2F/Srm5tn4sZxg5Jl
         A2yubRup1y2yX+UNpQDYD5LN0Tx9S/K+jf9NzwIDEE2F79qfOtcEj+p8ERcaemvaNRx6
         teTMMxb86gXlcK8AwKSotiNdX+5Flx1sWAFEiD39PTAmcF89cDFmI66IRWzYsx5Qk9Nc
         rVIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796517659; x=1797122459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9FkOyA9Tei3lm8FVhq6stKBkpmDev2Dy7zRlfJIoGg4=;
        b=mYGcpTUBvuOUUCgqsYm++aioXJcOpSJs3pULhiMBLi0sH6cfdO0esdspU1WRQB/GD9
         sQMPrMx3IXzHo9QTFaXnGwYepbg67h9iCB69S93g4C39O2dr1iKdUsQ2PFELImS/aV0z
         GGcdiygXlQs2DZBN41xE/4F1mfwGBI67P6tIKkI6jVbJbwjBAtAn925ATkjtK/XKCkEz
         LMreWIB6kp/HNXsj9X4NK6Tddyn3q/XZ0tJkh01WcQFBO6TG3qKE9njbHtnrINisOl1R
         XTg7Ng/Zdev+JaRedXbTZDL8WJJ29TzaSLyO1dZVqyqeAabmFVIvN6GX/iZ4GeULFQxD
         tczg==
X-Gm-Message-State: APuU4Z+E06GHynyGWzBYzaIm94nRFJNa2Tg8QZ2CHzsW/blnjixonjc8
	vJSmlvBYeyAL43EcxN0psj5OAvJwEp/fbwEiSURZr/yr6c+1WjN/oDN99c/rw+wseQ==
X-Gm-Gg: AZFdTZcwOooQCD5Gxtvp0x3JaQdYTr76gP+p29ensnUD9eKDJtbg3C5J/tEeP44LuQm
	fhjlaQ4jdcQ82wQlB9ykb1jqA77VCSpGJ5mWz8R9o+4Lw1q3S+69bdA8iOO429Wglc0ZssFc80v
	ZVibbSVbjV++Zjfj8mREkpJaI85+KE7ZiQP4+ardG8j9jHa7D91yrHWVLmjvE9K00S5jAggnzH7
	KTULBNJM+Zw76dGivwcf2mH2bQ8TGBMaYdteyKBYD41l0/LVth1PkJzVzRd006p21SWrSJHhKXa
	OeHVyQjevp3TpvZC2B0cci112No8p+GGi3+ReqTc+u5kgRvibhroC9+AM8p7LX8pJzRlZuh671Z
	4yeqPc1IQeettXzu5Z0PuG9ICshsvKYG8G6pp9Et/Plj8RhZu72Wgx95o+M2ja91Z0ivjIrgd5I
	T561RlASGz7nCvJpVyt5kE+Vb1FkeOACdwwAWyVDJaKPgHzLnuVaUEC/JO2kvLMfCGYB+bwTIFk
	4BnSBd0ipiOq0leJdaDkbKHSh4FKzHpzhk5cEHAa3D/V5w1hBF15x++lztVfIjujkSLveEEyK/S
	ZCVWxzOE0re2nodeEod/L7NmlFd7meDgp0uu/xw/ZE3sJPLzelCkSNokW7o+VL/I7E9+xwvxnT5
	GUt8S8kW1wJoPaBjNy7Xaujnj/L9A/qsXeOOskGCUMwxyWznsHv0bOHGkemAMi9rD87IhKc9UjE
	LBsGPWcBQ0xV1bqjGxdm2T6xNPybJWmq8Q7UstHoM0b354Bs6BXItcW+PI7YRLsFELRJ/QGYRD5
	IcY2rbnC/Wc0vTFwj47LZUW6/ez+ngJe0S/p6HisJeDEIsTn5ev3raymLTDsw8d2mFNX43A3dLI
	dZK270w2BqzQFVxwfdy6S589CoL8FjE=
X-Received: by 2002:a17:907:1b21:b0:c50:5545:b66f with SMTP id a640c23a62f3a-c52624b80b2mr452635866b.23.1796517658381;
        Sat, 05 Dec 2026 16:40:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.60.78])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b381e91sm292371366b.18.2026.12.05.16.40.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:40:57 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next v2 0/2] wifi: ath11k, ath12k: request firmware-2.bin directly
Date: Sun,  6 Dec 2026 01:40:52 +0100
Message-ID: <20261206004052.427431-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261114222058.184034-1-julius@bairaktaris.de>
References: <20261114222058.184034-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_164101_522145_A92EBD9B 
X-CRM114-Status: UNSURE (   5.31  )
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 14, 2026, Julius Bairaktaris wrote:
> ath11k and ath12k request the optional firmware-2.bin with
> firmware_request_nowarn(), which silences the kernel's warning but still
> lets a missing file fall back to sysfs when
> CONFIG_FW_LOADER_USER_HELPER_FALLBACK=y.

Jeff, the series still applies to ath-next 68963d5cbe90. Is anything
missing before it can be taken?

Julius

