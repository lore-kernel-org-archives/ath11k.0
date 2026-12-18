Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D43606A33B
	for <ath11k@archiver.kernel.org>; Fri, 18 Dec 2026 16:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MRid1PoA;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=G0s0bRsy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iTX1fzW0172OrBxov3Ek9/sbsHdHaBpqgYnFqgGOqFQ=; b=MRid1PoAi22Vg3
	Et6YU511YY3L0RKMgST1/4QNTT6iXM2nhz+vcp8Wazkinx6iChOcgZ/SzWJJNC7Ip3xFeT9UWTpJN
	e0OQ45VsMo0gyi+sJbcfXn0+x+jsw6wb8i2tYuu0Aljp9C5DNOxGhM6LSlw5MO2A8ioBGhM7MF57v
	934sZc3yzrxCeTvHiUC+uc9bf+8JuaekmES5yinQlzq8MIhpeXovr1IapBEb//Pka/0iPLkZeOLUK
	qSA5HHJUkE5VgcE1Vm9cgCWTSnDkfEwMXP3JOOmm5DXljNMhH3DWDzopWxaF81YbUnIRoTD3ZuEoH
	KEu3OCr0AlUPYMzNoHRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaYz-000000032iC-0iMu;
	Fri, 18 Dec 2026 16:12:09 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaYx-000000032gi-0lkQ
	for ath11k@lists.infradead.org;
	Fri, 18 Dec 2026 16:12:08 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c56ac34384bso293473966b.0
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 08:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797610325; x=1798215125; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iTX1fzW0172OrBxov3Ek9/sbsHdHaBpqgYnFqgGOqFQ=;
        b=G0s0bRsyhxRG08WqMutABGDv/iRmcTh3iHnM3g+osWpsnWIdiFRxiEGnBZzunyYPDE
         y73jiYfvRuxFweOF+BeCiS0n7cJa3eeSgYqSB6YucoDT9EWtMe78ht9DSqBp5usRRbiz
         LJiAaN/1ij4HsoOqILaDMZ3+q/7g9q30z9UbhziKonSsBy96dDgzC6hhskTZK7k1JzNF
         MJkGvb0m/eSIjeAL/lFB8TxXG9TgViIvFyB8rzcdS1qOonDJYpW1kbxE8MV0iGMtnh14
         psMK8nVzQjzJL5SMHyE14CchmGnG+cEOItZQSmxYfybh7Wa4h9vfYbnLxutQgrTAR2F6
         x7xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610325; x=1798215125;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iTX1fzW0172OrBxov3Ek9/sbsHdHaBpqgYnFqgGOqFQ=;
        b=DZsp+8dRQFOrJXCPmzamqdiDlVJAEitZMT3fsweF85j7jympod8x7jM+OY2/GaCYYf
         qSqb1hJDWyuA4ECBFO6Pc6LzS5S4PJ5AgkNDOriINp1LFvSX6t5Ep8cvQlycneBZFdwu
         Vdrr/Mg045JItG1EQFKh0UuKvRKxBLyF2cvTlirCxsBx85J8sO/bDR7Ke/pBS4ymL6D1
         b/qUWxunnlv+cmbalvRKANowToYbDTRMOu9etbGv1UXFWSqX2sh+Fa8ElCLtwD/04mpN
         l5qka1pHn3mG1Km/0IMd1W1oFEFXxjZUO4uDc5d0mquUtdTLZWeoC+c/3K4ANaTrFmuU
         GH4g==
X-Forwarded-Encrypted: i=1; AL+hErFDpk+Jb1aeuCKEfBvBMraFjhwfOvC7NFTtakMTMnXvRpi+VmXN6snRkKFmjC7lTuhM+uLQpGg=@lists.infradead.org
X-Gm-Message-State: AB4q+uFaSAWoH9qiZh+80RWcn/ZCA6ocI12dIu6eeI86Sb5fxwrUoLIk
	g5Kg1bCr3wrnflJrtyx77IJ/kv/t5kFSR3+iiVr/zVWXkP3fjvMwtNC9h4BBw0TTOg==
X-Gm-Gg: AZFdTZebw+g14CgBYXitnkCEiNhPXiVFy0hTf4lxGTPTAvV/nJIgMyt+r9e0Sk6BMBs
	vHkdhzKe+jBBrJ8N1dz4GAJLctboDmimqwFaFF5XN8UH4txaOHiw3iIYvG5Id3U9BeN60l34jjn
	dSubFGHXOnYl7Tx7dtjm0p/iFKP/hQrOCFs9HuQ6UPY68A9xCdLo/MZrf6Pkdwi3qGJ+2kBNHIq
	IWwkBBiit8/acuCcf4sgqYZSma5XZUgzrfI3ccEFUOhxHd7Ix/yx0DBMZtAtJkdCQwQ8CuN8fAL
	MStxv0T32ps+FBzzzpbcGHPfajZzAp5+qnUu8Rem3i9vXwzsECLip7fFvGwS5ASasX/9XkHq5oa
	fwF/d1tqROzQ5wKmnmLrPJfIBcd3ZYZTSAFtsPlj5binfSrowWDKqwpC+7yaRAKbAeOi8+VdwXa
	/kxg5WBBZzMnsg6CzEjb/VdupmNtUaFfJfp4K/p3TalhfqZBtfbpVzhOYYMRsor1bb+2rEKzDtO
	Bwje16+YswlBjxYSm2XFiA4+IuwQuVIz9X/+vhLEQ6pFSuMdN6Dz9ElVqcaRXddPDmrRYF8rM0e
	Zgbbn/VoIPsriM5QyrZam+WN3SQVZRhioa7LX1b6HTDzssX5E9ZxzrYWyQr74K3IBxSFJ4X/dpc
	qU88KGqn9IffUC0A3vDNzsgKJmRXoQkVGBr4jGlrWZ6WfRMDz8vp3raTgrrPx9jd7g2h6bxD69j
	gg1rnL7H3NJGE8Rkf/gr0TLi2YixazvaKbuHh5BDo4CTl0ikoBHze5mxAMG7ua/CseN7FkPwIEY
	SgZXvq+j1gRLhus+IqHQlGfXJfD7mnIa2gGN3JtPmqLiCYfBLf0n1e4HfmlfllEV2ikHIjO5BIv
	FGG8ZghdJjkg0pfdi/DOmm/i7LdesHaauuAPH7bKaY5HWZw3X5do4EGQ
X-Received: by 2002:a17:907:3e0b:b0:c55:7123:77e3 with SMTP id a640c23a62f3a-c56a35bcea6mr452796066b.22.1797610325168;
        Fri, 18 Dec 2026 08:12:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3dbesm277869766b.70.2026.12.18.08.12.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:12:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org,
	johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	toke@toke.dk,
	nbd@nbd.name,
	christophergriffin05@gmail.com,
	jtornosm@redhat.com,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com
Subject: Re: [PATCH ath-next 0/3] wifi: mac80211/ath11k: AQL limits per station from its PPDUs
Date: Fri, 18 Dec 2026 17:12:05 +0100
Message-ID: <20261218161205.1403351-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129144219.1443259-1-julius@bairaktaris.de>
References: <20261129144219.1443259-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_081207_249526_BA2DE48F 
X-CRM114-Status: UNSURE (   4.71  )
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026, Julius Bairaktaris wrote:
> mac80211 gives every station the same AQL limits, 5 ms low and 12 ms
> high.

Johannes, patch 1 is the mac80211 part and applies to ath-next
6c17058df513 on its own. Could you say whether a per-station limit set
by the driver is acceptable there?

Jeff, patches 2 and 3 sit on the ath11k AQL series v7 and on Jose's
TX flow control v8 1-3, which are not in ath-next yet; that is why
NIPA could not apply the series.

Julius

