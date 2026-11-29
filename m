Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970409;
	b=xDCMgNwxqQdTCpSbDwrgWxVqJLptS2nIcbOrx2uercC5y5XqihvcxP2CyDDF1Rbqza3a
	 qGxJSU/+DeEecS/SHNQsx2xOQwVTUmUCYeAdag1/KkW9CtGzTVHvuSTbSNc/9GeIK1WZU
	 PqS0CfOWMNBfghX/FOsj2umdCxj8tW3P8pLjwe4ktpGnLARMmVsVGBYAxyXX28ExOVnWe
	 wDbCz73AEBQDiUFQYLy2w2MggJcWZNI4rwt3j5Gb/USLpVp2h99dVZOOP1xLE1EdRh8zb
	 QbGL5DVfDgMkrPtTV3wynU4z0kH1J5+LikiL0SJRpxgamThoVJiyxTssyEGA6I7J2ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
	b=H5hmedlWAnPMLuvFP6sIL4ApTIvzAh9kpJe2DWrqXzUbOf8iIBXGHXHpZvvit5PME8fg
	 h/29qhV/gsI1DglxqetsTkvFhRvzyDGQuTt4GxqCGi1s808PXOf31/xlZK8GiojrgpF9j
	 COvIYTudrO+9LfLREFr+JxhKwAXm52fhJzUucvxZvJBgzMnmEcd1Mzq4czPUS03AvpKeS
	 MWtISeidpaltizTfn9XfqKKbLOUzmFO+BKRNsIMf4lMerm23X/QfXku1EYdhGJyEcc+NB
	 RKcnIEGldfpJg86Xzt/1Cs4sQ5rPuO9kPg20m6LBrUExPVDxr/SiN8S+OLA6cFYtgoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFJk1zDD;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5C6606A327
	for <kvmarm@lists.linux.dev>; Sun, 29 Nov 2026 16:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C5C6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFJk1zDD
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38699cf08dfso12831444eec.1
        for <kvmarm@lists.linux.dev>; Sun, 29 Nov 2026 08:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970409; x=1796575209; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
        b=vFJk1zDDrBAUkJSSxJPTxucIq0YLiqSV/lXsr6JfQZ54tC4FTO1PcHFB0uTB6PrEXO
         8pnvM/RjNpV9V1yDY/GgUBYQa4Voo7dGN+2t/548DaIQKOLIfHcF0YONnYyEiMcCtHab
         qPyhUt4d7zr2RO1CujiDnPHjrgWbsHuNL2k6RMoB8iQ6rQFjKpUQx34xL8HVStP7lcBW
         OW4AF5Ms+VBpHLGkK1EBUEzn80rZEdQvUZgDUu+GNTOnq+3dDFpfJxFavgCKgUagV08R
         G7+yamXYdxgjvR+1onmyNr/8vcJBr7ge2s2O1guz7hdz6NmfQi7nJw5CFWC6U34lsiH9
         +BFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970409; x=1796575209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
        b=PSGfDBjpTJD2IaBoxpRA3etZigdgEG6Cse/UiILze/NQ/vlIKP7HFFCHarRTa64Vus
         IDoD7mpqhw+yRC5v1V4N9U3ENWNHubAOXQ6CwAdXwvxeOERGE8zlPHm0+R4T0oocpT1F
         FkWrFLAK4QpxOqTgG91XBrnAPjkYC11fPYjpHTNPILcZb6rDt+vtSXsJ01y06x3yO401
         aF9ss/sBgD3dk9VItTLcs3UvgmI4yV1E1GgcTjZD2DCWsu9zH+QQfrbV2wMT8vhVZwtG
         TMT6QM5c3A8BvhKxT0hWevSaFR2C0Fdxi483OkObfVDjTL33LYOXbWU6n/AxhJ+D1CVs
         LFeA==
X-Forwarded-Encrypted: i=1; AL+hErGYadO1qV0wre7g0/2WvkGkne2lxLBJVoLOjrR4tl0XsKz1p63q+RIaBdx8SL82aiDhZlu418s=@lists.linux.dev
X-Gm-Message-State: APuU4Z9GluXg2XK2KGEtK5NgNU9ubL/vNWn8P7b12EuCMiMGgqtWTKxG
	TSCudc+HWuCP8wt829ncynIU+I4+u80vMplXQ2v9MCiYOK0+QDzsf8c7
X-Gm-Gg: AZFdTZfXBT4cYIf2E3aEJ2iCo+dfVjADEFajMQ6fp726yez7Ps7JnBd4l7Dn8FBsiXs
	DmQE+vOV45qd+L/6+Z+aUmB5j3qRIo9q1sBVKoccyfAht+pMBJs5DmeaWXqPNmDcuGmp3IIg/w3
	VmjrnrPsMNo/540AUrJMHheWgq07b6pdwwDFjZDQCFri4wS3tKwQtGePUxwa7iZ74dwxLJ4859H
	EpGE7MyvH0fLlZgdo8LHttwJlzqnPAUINvelXBGpMajwNKxnln5SgxvEmuq8rXJqFB91GAewHUp
	SgPk10FamQVsWOJxl+kuSz1TAva9g36rSIPfj+P4FfGZBBhyRlto68vuDk6iFc+BDRFFLfnTTcJ
	uQ8hTGV9nLPKo8lceUuVX5Yed0yuSblPmxRa4DTrcHUCiHkiBpMMrCey3BNSPUpAIVGL2xeq7PR
	RHQxjwIgNFiJUvFZwa/4w8eU8C66CSsrSOIgQxhPD8kUUa2pIYIYhBWK6er7RnVcpLcb+Qp4yVl
	kKLoz9lPIkObcEspwD7HrK9gmd9+VpzC8JSwSeIzYFVplzCb2V23N8V4cdQ0/97CfMlHU8v5LEl
	3h4glnzaQVtgO2RmWAfu7XSCfAsxeyD6u5pEaCIUQBbT1r/c9Z7uNpwbpe+SsZNWR8awHQWqf41
	QHtOnW75jnRbjUWyb
X-Received: by 2002:a05:7300:1909:b0:383:f646:9feb with SMTP id 5a478bee46e88-3856c4b8304mr45182748eec.2.1795970408517;
        Sun, 29 Nov 2026 08:40:08 -0800 (PST)
Received: from dev ([223.181.113.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm51901718eec.17.2026.11.29.08.39.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:40:07 -0800 (PST)
From: Tanish Desai <tanishdesai37@gmail.com>
To: dwmw2@infradead.org
Cc: joro@8bytes.org,
	pbonzini@redhat.com,
	seanjc@google.com,
	thomas.lendacky@amd.com,
	ashish.kalra@amd.com,
	michael.roth@amd.com,
	nsaenz@amazon.com,
	anelkz@amazon.de,
	James.Bottomley@HansenPartnership.com,
	huibo.wang@amd.com,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kvmarm@lists.linux.dev,
	loongarch@lists.linux.dev,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	kvm-riscv@lists.infradead.org,
	x86@kernel.org,
	coconut-svsm@lists.linux.dev,
	joerg.roedel@amd.com,
	hmushi@amazon.co.uk,
	snambakam@linux.microsoft.com,
	dwmw@amazon.co.uk
Subject: Re: [PATCH 17/16] Documentation: kvm: Renumber KVM_CREATE_PLANE and restore the kvm_run label
Date: Sun, 29 Nov 2026 22:09:55 +0530
Message-ID: <20261129163955.17613-1-tanishdesai37@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261113002948.53522-1-dwmw2@infradead.org>
References: <20261113002948.53522-1-dwmw2@infradead.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

David Woodhouse wrote:
> -.. _kvm_run:
> -
>  .. _KVM_CREATE_PLANE:
>  
> -4.145 KVM_CREATE_PLANE
> +4.147 KVM_CREATE_PLANE
>  ----------------------
[...]
> +.. _kvm_run:
> +
>  5. The kvm_run structure
>  ========================

I hit the same kvm_run label problem while reviewing patch 08:
with the original placement, the :ref:`kvm_run` in the
KVM_CAP_SYNC_REGS section rendered as "4.145 KVM_CREATE_PLANE".
Moving the label back above section 5 fixes it in an htmldocs
build, and 4.147 is the next free number after
4.146 KVM_SET_MEMORY_ATTRIBUTES2 in current mainline.

Reviewed-by: Tanish Desai <tanishdesai37@gmail.com>
