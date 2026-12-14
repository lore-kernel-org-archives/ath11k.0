Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1FB760712F9
	for <ath11k@archiver.kernel.org>; Mon, 14 Dec 2026 14:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3+uA0Xrv;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CoA71lKs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PxSZ3N3g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EkBhGumrTOj/mjxPp4Xa+/NmxYPwlDYtUTSf2jxN3gA=; b=3+uA0XrvOjHWGQ
	A5XNvJSQML3NC7L4KCs9PtBWyZOcp2dQQA0hKf3AYY07V4/dh1BNogwQzPbSK8qjCCULJGoXrB1/+
	AvYqrNiaMvxeIDZ0p6jKYJsrR2dblTa6v2DBPB9M7vXNqCxi63pKhoZvHSijxzRGZGJcAGMj/9j+Z
	YzLf7OvSbDZBhakgw0wpU6i1qj1UIPbqV9wF5V83TINu0kPrTt+HrM2rw5cC6AAE5KHg+3cJTX6qL
	4XWUzvdPJ/O/F4KvW8YM3U/I0jdnklLhDDnO1J6lvUgwAdDytmZSahLBzKu0o6zpOhZ9cyWjIVlNR
	IQYp4WdBwsllQmvN+keg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Mo-00000007syf-2xVy;
	Mon, 14 Dec 2026 14:49:31 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Mj-00000007suu-1LAY
	for ath11k@lists.infradead.org;
	Mon, 14 Dec 2026 14:49:29 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkJW51531235
	for <ath11k@lists.infradead.org>; Mon, 14 Dec 2026 14:49:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EkBhGumrTOj/mjxPp4Xa+/NmxYPwlDYtUTSf2jxN3gA=; b=CoA71lKsZLb45kk7
	IYuJl+xWznraCAWfrWLLv4SiwHBJDiuQQU2GY60af3z7iUvTi+9l51y3G98HEGEI
	cN3MiS+s3x68i0M/Td2pcINFt9mkw97ZGx9zAsPoZ8AwflMsZOwMyOvqQlHciVM5
	Tu+fqe2GxFULbg8ObhrG8yivuDZQJnRlev8KaYq6sNclraMgZ7ouBpvNi7ReGHhA
	rZ/7rjvgDr4/w+sHLXTLWiyXVaU+l797vWrGE2mNXbuwBpOtTp8Ot6EMHfAiM8Fz
	kdly1DorWKb+PTWWIcSxOPD43SokOIeU4aTvL2lIIn4hMUtACyXc3MmzdsyyAXJQ
	zclsWQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8sbp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Mon, 14 Dec 2026 14:49:24 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d6036854so7703628c88.1
        for <ath11k@lists.infradead.org>; Mon, 14 Dec 2026 06:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259763; x=1797864563; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EkBhGumrTOj/mjxPp4Xa+/NmxYPwlDYtUTSf2jxN3gA=;
        b=PxSZ3N3gBYbPeLZ6eSHUedK/kccDdSHXmuLqG5SE/9yTATefIHYUGFleme5/AMpVp2
         W9wEiAq33QAM9oNsglGjXHFpcks+f8fnWFBpCbi7FwYUznuENoqpZNIN39/g1R2Lk+zg
         INbL9sbHXm84mhp5w8naEf8+ojQIpje8uhXI+P6akAgelAzWwQwk44c4eULo418TD/Dd
         gtMpcj5LROWWOVdSmnYrun/ns0siBBdZeGLR6phUSukneqxYw2CHd+1EBbk2r6RFEPBm
         8eNEHVcqC9XXo7hfgSmO59o3Rw9zVa0KTTN2FhK7T2NiY0FOhn9bd8Qlyct0tWjEkvZS
         ZxDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259763; x=1797864563;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EkBhGumrTOj/mjxPp4Xa+/NmxYPwlDYtUTSf2jxN3gA=;
        b=vc89zafpfm42GE/KqD5j3CoW1+l76BdzMlvDMCbJywo1SPvQrgSGjW8huk1RlECYei
         biwGvVti74eOYoRKrU7Dn9fdmAWjq2PoN6VrpeoVI4oMWuJugqZZyJL9m4i/79yhRcy6
         bX82ua2O4dqpYK4MNudCbvV7qX/Z4ILY7R4DfLpXxUE/crAUlssUCHVvPLOaSe7/RLCc
         RQbSCcc9VZNejTdI18btjyz5Ve/JfFhoZc7m+Rbe+dpfkGMf29pN4ESuXPD9XLhQ2yG+
         X0rrngUMOYS0XVeoiuBGVHvIQ4+3f+lq5y6AvmpjuH3PqvWbB2H4nQm+I/jWmsbh602l
         nW9A==
X-Forwarded-Encrypted: i=1; AL+hErE2PTc+XrLe55x6Xb9+sSpZIOZbGZJyAXv6OW4TtintTva5njlOE0SH9MWFuG/n0UwbGBP7+SU=@lists.infradead.org
X-Gm-Message-State: APuU4Z+z6GTz6HjWY2OPc0fD16wkSILAOEQQwXlCBTze04nm/H4EV7uq
	UjAMphNirQmwDwe89OUwy9eliFMFgnpngWcttXvbbWk2aPnIuIVZgtrK74i5TkbprBV15pmSaOc
	SAqSmq9hG5AwPgyH1w2Vk6bbiQJUpjRLGfhz2tyVOcjXunK6AJIfbf07bGA0sDihd
X-Gm-Gg: AZFdTZcAmeFTg4rh/fRIWXzcrCnFt8D6Yc3gYprizbyDgmnuPU+rfL1uEY16pTYSg84
	qylcFln0HWcHKI410rQTdjdCCnQCGgRBzIgm8CvXR+mKLn6snBaz9uogfjOjCfllOJVDR9nfvaT
	J2xfxz5Iaak+PyG7Pq83BAjKnOCIa/Mh7OQzXP5U41gcvKnUybN+3+P9hDemfLfnp5rvkH/XPNj
	FAr5hKJ4uY9JOZmzWNABcTVEGm6PwNu3Jggv2ydmZBzWcIf+q7pN+LfHYzy3q4tUvlqHrM4d4Mv
	nm5QyTn1GmA/wys3wqtDfxh0NvWMkDI8xjFevW9q5HKbhmdr131qaDejP5VcPaIpaPlwifSzj66
	U83dg4qdCkhxq1to+krmFTyJ37rUEVxA+N79htnO2AcdPa4dXh+6ax/TSMa+eWl+Bd+b3rh8FZW
	YCg3W+e3a52HloJ1cj675oHE32JaKbICsbgr4lcg==
X-Received: by 2002:a05:701b:4242:10b0:1b5:3878:aa29 with SMTP id a92af1059eb24-1b62536d093mr5360340c88.38.1797259763250;
        Mon, 14 Dec 2026 06:49:23 -0800 (PST)
X-Received: by 2002:a05:701b:4242:10b0:1b5:3878:aa29 with SMTP id a92af1059eb24-1b62536d093mr5360299c88.38.1797259762376;
        Mon, 14 Dec 2026 06:49:22 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm22813952c88.9.2026.12.14.06.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:49:20 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org, linux-kernel@vger.kernel.org,
        Hongcheng Zhang <hongcheng.zhang@oss.qualcomm.com>
In-Reply-To: <20261106020809.3580396-1-hongcheng.zhang@oss.qualcomm.com>
References: <20261106020809.3580396-1-hongcheng.zhang@oss.qualcomm.com>
Subject: Re: [PATCH ath-next v1] wifi: ath11k: add usecase firmware entry
 for QCA2066 hw2.1
Message-Id: <179725975986.517218.16324759142945396652.b4-ty@b4>
Date: Mon, 14 Dec 2026 06:49:19 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX1RP8krcuShH+
 B9b+uqEnR3QahhR5ThW/med6/ijLWJQgSlYdOKxiOdzwzEZaXG4taJZ1gCpDs/kU9sp69YJ86VI
 YlvdpdLT0BrbICX8evcjESC05u9l520GI6L6Rjb3fHTvJtPr0ahv4r8xHZTBn00I6i6DxJt63Y0
 YZ7UXPjFgIt6VOVe2WD9RwUifq+rsYzpzNn5XK0G80XJc25s5Yt6opaYB4gfSiTGeUr1CCMn48H
 VWT9crpw2tAbbTkfVUXTcnwzKW7f2RXKha1/3hUCTAFBpLzbek5Wsb3U/ORdZR8p/zFKxvIVDwZ
 DzvZF7xvCx3YXr3SmoFgpSDV9CpFkcFG8vTsNSwVcLDyBS4+f4KnjSgO3TGGeqH1iuHGS83pyS5
 sMD98ApqQXLtJX+gb2i9yOBl6crCrMwPkrrT+Mp2/0kCVa6ah/sTqiaD9K8PpfCO/oRBjO0HH0y
 u3FPa5n8m1Kj5u96hDw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX8kG7Dalw78HS
 wPHbrSIRFDkTPaRKHD4OlU8X5feF4GfEtZ/8kvh8YWsbymgA6YwzBLaM6+d0f8hu7QHfdN3bgxg
 cvKih6sqmvwGrhJvNsyVdhXy/ld4Xts=
X-Proofpoint-ORIG-GUID: aypk7l4S7T4EJjSVmc0G15j0ppg7aQhy
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b2001f4 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=38uOJd1x8bnEsvVciosA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-GUID: aypk7l4S7T4EJjSVmc0G15j0ppg7aQhy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_064925_493456_862B8CD1 
X-CRM114-Status: UNSURE (   8.57  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 06 Nov 2026 07:38:08 +0530, Hongcheng Zhang wrote:
> The Monaco Monza platform (QCA2066 hw2.1) requires a usecase-specific
> firmware variant located under the nfa725 subdirectory.
> 
> Add a new entry for "arduino,monza" compatible string to ensure that
> the correct usecase firmware (nfa725) is selected.
> 
> Tested-on: QCA2066 hw2.1 PCI WLAN.HSP.1.1.c6-00302-QCAHSPSWPL_V1_V2_SILICONZ_LITE-1
> 
> [...]

Applied, thanks!

[1/1] wifi: ath11k: add usecase firmware entry for QCA2066 hw2.1
      commit: 1c1e3d853d313aff1326050d2939665425a046d7

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>


