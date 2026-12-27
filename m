Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F026C606A683
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 14:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V1gVdPhN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tpr38sEX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=otYRWOOWj/KARRYnJMlwzzOmpC3Et9Bc9WSJBoU0KjE=; b=V1gVdPhN23asHB
	Z7EakfXXM2hOAeF+18lGkE4SkvbULwSSR23Qyxn08JRlS+xQ/1WUuzIu0hoFRk5vD2zbMhHVI/ldH
	uQq2/auLWIXjyyxJcUQnbfmh+z8VSOW27QwXqPab9Bee0LdpGfm7fyF/zOYNin8zF7b/j5LU/v3f6
	gKrb/dNLPJrHp7BN6jAjmNrdlNSART8NA+bxXOuOjSEAwfpZMy8BMlrSR+N7HZjP9P93QVoEsseD9
	GSJUBZKWKYF0fA1CCx1H6LHRw9ZZtI2muKikM32bDe22uCpuboz1BhRwKLSnUkceiEbmm8IJds8Dw
	jZTmbxPuNuOWq3YHGrTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBe3-00000002R3T-19is;
	Mon, 28 Dec 2026 14:24:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBe1-00000002R25-3qiB
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 14:24:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 59CC743981;
	Mon, 28 Dec 2026 14:24:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64B191F000DA;
	Mon, 28 Dec 2026 14:24:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798467853;
	bh=otYRWOOWj/KARRYnJMlwzzOmpC3Et9Bc9WSJBoU0KjE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Tpr38sEXRRD3p6hGPeJytWd/c2fmgsakGK0y3ONrIrlVBZIWPdvYIAmBf4oROrvtu
	 tyQLeQp5UYp0BPBftNRdlEo9mSQBboCX8tAcuvi7tH5n+hXaJ2cfxFY6kFwznL6CCB
	 k2cYT1PYf7WVF8QtuTcwZ2R+3/CEixK0OniuxU2ugOHv/0GSSdRgyUIfX0uJ1pytc4
	 AK6R46Vj9y0WJsv1lVbiHnW9KjCE8qO6jbM5AV9AKaZy5bJgF8+HdcG3+333bMC22g
	 drZBROU/bxwXWJbe8XMjDSbbBoka22sP8MnVHeN065OgN0bHg67H2nz/CefB2R241F
	 ZtFe2zYuWZRLw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 907DE4279558;
	Mon, 28 Dec 2026 14:24:06 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 Balakrishna Godavarthi <quic_bgodavar@quicinc.com>, 
 Rocky Liao <quic_rjliao@quicinc.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-bluetooth@vger.kernel.org, 
 Demeter Barna <me@fromdisposition.org>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
References: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v3 0/5] arm64: dts: qcom: enable WiFi/BT on
 SM8350 HDK
Message-Id: <179839998470.962067.16872812121410265269.b4-ty@b4>
Date: Sun, 27 Dec 2026 19:33:04 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1313; i=broonie@kernel.org;
 h=from:subject:message-id; bh=6xupK+cRwsGb9REbIf/E68sLBhXUURQ05/N4Qx++59A=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNChlPe6491HfwodHJjWf+sns4flWbcc/Ob9pyF1cl1
 4Q9wsUSHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjI3SMM/3029rmWpfdzNuVk
 Wnj8fdw4U1+ER9jqV8Q01xVJPxsO/WL4H3tpRbvhxpCQntRn+zqkdobfUlvLwsw4oXpW5AN1l90
 yPAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 27 Dec 2026 20:54:01 +0200, Dmitry Baryshkov wrote:
> arm64: dts: qcom: enable WiFi/BT on SM8350 HDK
> 
> The SM8350 HDK has an onboard WCN6851 WiFi/BT chip, which for a long
> time was not supported. Bring up different pieces required to enable
> this chip.
> 
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[2/5] regulator: dt-bindings: qcom,qca6390-pmu: document WCN6851
      https://git.kernel.org/broonie/regulator/c/d217e25ae93b

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark


