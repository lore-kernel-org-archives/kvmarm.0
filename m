Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638771;
	b=bSVbWkxJLBvjEr51yDIV4kDxdccNcyqgR2tGAQyTKZ6NP2ENkhB9WGBwaoZUzkZKVzIj
	 FMZuOb5OWOX4go8dAhzgUahAMFKeEFQV+U1nQDE2/zKrYCklhXAmFMfrl1xMQKNjEs6lx
	 KkUdzCKrJhkkgyJcdeYhvl8p5sro6dQkDNEgqCk2a3lBrtuLUhHRuI+qGJ1jWf2EF78b2
	 Uw3jISMhsP2IDCq3Tusdk074u4gMr2gz/5MZsw5tzYTPpRlIFxqVSxZkkYkjyeetbKIOc
	 1OSbDwmxWWfbO0N3VOeAft8OsC/AyvlZLvY9dI8zipbE8KscH1rLdC3epQp08zJ3ZAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638771;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KI/2B1uQ5a4134z0TfmhQQajP92Eo2VNQXFeCYYx/vU=;
	b=1hmdz9QwXNqU+Ny9j0CBOhiWzMV11cGJN6DBQ5PIuP8CJZZwr7oUMwjdW+QzH3G+0OzB
	 2rfwkErMjltx/1PW7/NyKGqV/hSc+cPvUHOJV2Jf1LiM678q0PoWLivwu536WJYCsRL/D
	 BMxCNFCosV25gAOoqJOkA2SAol5w97l27DVDSdLOKJzRrRxZ22C4M2f+HD8C+KuxT7+da
	 M5IpypwHDEMiZkxrHPFFMwFAfBJhedBYR8cH4OtqF4fl4BrQmm5zuHRgIZpfTT1TeerNg
	 mQi22NdzRsvrmkgSBV9CuDbZoZkgjtxWggz3a2OqfsZKlhNSmnNpPWr1dReQ1MmH1xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiANH9JI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE118606A32D;
	Sat, 19 Dec 2026 00:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiANH9JI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17FC41F000D9;
	Sat, 19 Dec 2026 00:06:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797638770;
	bh=KI/2B1uQ5a4134z0TfmhQQajP92Eo2VNQXFeCYYx/vU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LiANH9JInQpMmxEVQ+FkOsTphZWBSzxf+QKtMpGVfyCkcouGayEKrX3VVZl/08Aop
	 MGTifJkODORG5GgjeO5hggwn59an1QKc/+FQvSgIVaSgsywADa7VEdYZ5wEpnXWtpD
	 JVMd15rkxMuVXv/X2F52PnFf07WU5e6zOjgvHrhxYZ6TYIzP8h7Jon+dGqOHSgadIy
	 1CSfkQCk5TmzTbLsRefZ4cEcYVYXiYRVebBfNaA5T/321vBV6s4Ulq0aH535asGdMl
	 PMATWBA83Bk5lI4NdGLCeRFJH7GHG/yYNejwQ4/UKnPwndF/k71hkjQTs3fhkVBBgU
	 qtS3+d73CL2Qg==
Date: Fri, 18 Dec 2026 17:06:02 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Kees Cook <kees@kernel.org>
Cc: Marco Elver <elver@google.com>, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nicolas Schier <nsc@kernel.org>,
	Mostafa Saleh <smostafa@google.com>,
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev,
	linux-hardening@vger.kernel.org, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Mark Rutland <mark.rutland@arm.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com,
	linux-kbuild@vger.kernel.org
Subject: Re: [PATCH] ubsan: Allow sanitizers to warn when UBSAN_TRAP is
 enabled
Message-ID: <20261219000602.GB1622007@ax162>
References: <20261217110524.2799846-1-kees@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217110524.2799846-1-kees@kernel.org>

Hi Kees,

On Fri, Dec 18, 2026 at 10:13:01AM -0800, Kees Cook wrote:
> UBSAN_TRAP applies to every enabled sanitizer. A kernel that wants
> out-of-bounds array accesses to trap therefore has to either trap on
> every other sanitizer too, or give up their warnings by disabling them.
> Bit-shift overflows, for example, are often harmless, but are still
> worth knowing about.

I am just curious, is this something that people have actually
requested? I find the position a little odd but I guess I can see the
value in being able to treat some sanitizers as errors and others as
warnings.

I wonder if it would be better/more intuitive to add separate trapping
symbols than ones that downgrade to warning. As it stands, this is sort
of the equivalent of

  -Wall -Werror -Wno-error=... -Wno-error=...

to default to errors but turn certain diagnostics back into warnings,
which seems like a riskier/less maintainable scheme vs.

  -Wall -Werror=... -Werror=...

Because then you could just recommend people turn on
CONFIG_UBSAN_BOUNDS_TRAP than having to turn on CONFIG_UBSAN_TRAP then
enable all the other WARN options for whatever other sanitizers they
have enabled. I see it more like the global CONFIG_WERROR vs.
CONFIG_DRM_WERROR. CONFIG_DRM_I915_WERROR, CONFIG_DRM_AMDGPU_WERROR,
etc.

If that does not work for some reason, it should probably be called out
somewhere.

> diff --git a/lib/Kconfig.ubsan b/lib/Kconfig.ubsan
> index 1ecaae7064d2a..c36bd64d11687 100644
> --- a/lib/Kconfig.ubsan
> +++ b/lib/Kconfig.ubsan
> @@ -35,6 +35,14 @@ config UBSAN_TRAP
>  	  out the details of a UBSAN violation. It makes the kernel log
>  	  output less useful for bug reports.
>  
> +	  Sanitizers that should only warn can be chosen one by one with
> +	  their UBSAN_*_WARN options.
> +
> +config UBSAN_WARN
> +	def_bool !UBSAN_TRAP
> +	help
> +	  At least one sanitizer warns instead of trapping.
> +
>  config CC_HAS_UBSAN_BOUNDS_STRICT
>  	def_bool $(cc-option,-fsanitize=bounds-strict)
>  	help
> @@ -65,6 +73,16 @@ config UBSAN_BOUNDS
>  	  to the {str,mem}*cpy() family of functions (that is addressed
>  	  by CONFIG_FORTIFY_SOURCE).
>  
> +config UBSAN_BOUNDS_WARN
> +	bool "Warn about array index overflows instead of trapping"
> +	depends on UBSAN_BOUNDS && UBSAN_TRAP

All of the WARN symbols depend on UBSAN_TRAP. Placing them under an

  if UBSAN_TRAP
  ...
  endif

section would help clean that up, although I do realize that would
change the order of the items (but maybe that's still okay?)

-- 
Cheers,
Nathan
