Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9879E606A333
	for <ath11k@archiver.kernel.org>; Sat, 26 Dec 2026 20:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p1VRp0Fg;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YXh8BXwJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Content-Type:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oyRr+ITlEkDzpuCDEhEHnP4FBHBN2bzYqfLKnIRAEp4=; b=p1VRp0FgxQimWg
	qLQOIcwz1EgS14J/1zwAluUNrzfNWChAGBImhFTmklLaB3KTIzrxUgfq2pz1oNc+yLK0G6W1s87GX
	k84h/j9TQclfsGl/dZwczx1TIXO1bSPH2M/pAHFQaBABH29MDV9FjjWlHBX/as8j7jB1L5rPQqtdg
	bViDiriVsH6f2NzuqFiWXHQ936oke4Q7t150eXeyHQV84opfBQibWaotDcn0KFZgV/hEVPX0r1R78
	ZldfP+6m4L+HUpcZKtb+xXioSmjUPwthqTGXUgkg2MQvWGwwtRaIVu9XCUkhAD6t96lEcWsAz1428
	rBzOls+qteXO81nGOpnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYh3-00000000CpX-0UyP;
	Sat, 26 Dec 2026 20:48:45 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYh1-00000000CpE-1BYN
	for ath11k@lists.infradead.org;
	Sat, 26 Dec 2026 20:48:44 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c56ac34384bso631660166b.0
        for <ath11k@lists.infradead.org>; Sat, 26 Dec 2026 12:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798318121; x=1798922921; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oyRr+ITlEkDzpuCDEhEHnP4FBHBN2bzYqfLKnIRAEp4=;
        b=YXh8BXwJ1iwaWpfKqiWoLVFr4BrVNgsSppF4dMbt4sDXYbnGbZtpFktzkYJU/HInPD
         iIX4FYGk67p9MXb0zw3FmDBAe11DyC384eWqsA8QKLpuT45S2uJW3pGcCJA/nmw2sCVX
         rMt/vJ276S4eAl4SDeXY0QW/8ioZ7NRGz6VK7rjzXpL6quRjLv8GgSRI4IXyB8+Z5hsF
         M3oNrFwQHKAHU0+BfRyEf6Gzbm05NT9EgG+Wwj+tHAIzihqi9qQZy/94h247WNZrJAU+
         gmDg7uUEVn3eg+pDlUB6YOhUjMZP6xnqzocbd6WZz63/AkXwLCKgB62sx2wTZ/e7SETI
         GaqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318121; x=1798922921;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oyRr+ITlEkDzpuCDEhEHnP4FBHBN2bzYqfLKnIRAEp4=;
        b=O2xOxDpgw78nIS3Ivo5S6fjKKR5SPYg4SFjqK3kMQn5MA2S3F3powPrqE0btZlgbhq
         K7PjgAM4i9vO7vJOicgBjljEZAS2os/3nPZbV0RQ2r1JQ2YTbBmCfNZ3VOXVyCM2oE2c
         j9GaG5mVuGCKbbQM5kTcmZFw6V+E4J5UgYTUk+e71DYz6IBIjyl75D6rWtItU8NFNE1b
         4Eh1IQYtTOh7++CJIqrR8LkzL26Sixmj3Msqm5F2/9tn62CKNO6yE+jqpEl6SN+PQYmd
         7qiItCAxWWduShMboFl3HllpkJA6I0Zs9gSwF0mQUYr658jeA24A6AwHvb6UTLhKxxLG
         lghw==
X-Gm-Message-State: AB4q+uHi7fRZc/9WTFZ+AwC1D91AyETC43VyGR/OEDXly2VLWUTTkRP3
	cJjdYzpShekPbgwblg85cuc2tv2PoXitP/ExUuYvFkKdHtyUO3qsQZV+xAF89sU47Q==
X-Gm-Gg: AZFdTZcx/4Kt5Nh8nr5fyOUWDuOvnJ44LjmocAtMs/pxbLuiyP+Lt4Ke5HS2Sq3y8uL
	A1nfyQtXB6rwPPVVpPD9xHVSzXws4gPSzcoGk/vHmtTIJv1RAxepCanEzc7s5qHa1I2POw50lnT
	vZuGyMX31lTAd+prtwQqjGlcL0/MJ0JzAKpXpiVrs/KwKaL+/o/KXDh4DMmiYHO2105HpdlOWVT
	RSk2YKG253P/0YZ9ZZU/xYVe6rAGbgD2bfmnqnwVQikxJp+IC/jK5MDtC0oIx7WkYVDdTOGRg70
	rr12FfML4/lq7CIbR8wWKdxtxP2anairJYlmlrBWOVwuysKxJGy7SGlSWJsdNIdh0Zah8Ueu1gC
	bRT0qKrxR0b8Y7Rah7c5SLChd5IBVHHq+jnnFxXTkp2StJbg0GnXSiQWmp2VY/clHtzqQdjVjj3
	u+XBuJgnPYvX2AEsFsvjQpl0mHsRigtGtHIOueDFlSQceMpytljk+mSPwN2bd0KEBTypTEjV6ti
	iEIatgpuaHJ79PI92B3elGAN6G/zAxh4hQTB3hBTm93yCniFIdokqST9fSQfS3u5zdmvqej1mYr
	wUlfiA3GBwjLXrwLJT7d/Y5nD6PFfWp1Jo5TcXvH+cdxdZ2n63MN/J8G+EiZnfSeYZdcV16sXmc
	k775PyX2ZAwco/giK8HaJvKgAFr3t/Ts0idY2+/U0bS/I/t8SlRajsIvf1yCj717eufRMYyhr0n
	UXw7/qvsi/hpx3UOQv/YAHpcPGmlBUZLXfGDzYyw+TBeaH5p4CGJURqLZmZNOvaJLXUZ+SzT6hR
	Qo/P/7TQWgMJtv0+6t/1xdIbp/ncmGCqNg/2bCyWD1sfRtNvg5ke+q84VQ+I4wzSSb+A5HoSHFW
	SIoJyAIRBVScHtuA6L//SilIRGNw8v5LUu8z//Pe7JKOe/AsUh0tsJ49pkSXIv+Wd4OxzDWkjnY
	=
X-Received: by 2002:a17:907:5189:b0:c2e:5efe:f1cb with SMTP id a640c23a62f3a-c59ea7f879cmr961853266b.8.1798318121249;
        Sat, 26 Dec 2026 12:48:41 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3368sm628335966b.38.2026.12.26.12.48.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:48:40 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next v2 00/10] wifi: ath11k: cut the per-packet cost of the RX path
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:48:39 +0100
Message-ID: <20261224-12-1233981-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_124843_374703_6423013A 
X-CRM114-Status: UNSURE (   4.70  )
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

On Mon, 07 Dec 2026 08:27:41 +0100, Julius Bairaktaris wrote:
> On a Xiaomi AX3600 (IPQ8074) access point with one HE160 station sending [...]

I withdraw v2. 1/10 syncs a buffer past its end, and 9/10 updates
reo_dst_cont too early. v3 will fix both.

Julius

