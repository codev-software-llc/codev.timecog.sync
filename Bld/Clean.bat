@rem ----------------------------------------------------------------
@rem Setup the script.  This will save the current directory.
@rem ----------------------------------------------------------------
@echo off
@echo Clean - TimeCog (Sync)

pushd %~dp0%

@rem ----------------------------------------------------------------
@rem Remove VS generated directories.
@rem ----------------------------------------------------------------
@if /I "%~1" == "all" (

  pushd ..

  FOR %%X IN (.vs) DO (

    @if EXIST "%%X" rd /S /Q "%%X"
  )

  popd

)


@rem ----------------------------------------------------------------
@rem Run the clean script.
@rem ----------------------------------------------------------------
pushd ..\Publish

@if EXIST bin (
  rd /s /q bin
)
popd


FOR %%X IN (Sync) DO (

    @if EXIST "..\%%X" (

        pushd ..\%%X

        FOR %%Y IN (obj,bin) DO (
            @if EXIST %%Y (
                rd /s /q %%Y
            )
        )

        popd

    )
)


@rem ----------------------------------------------------------------
@rem Restore the directory.
@rem ----------------------------------------------------------------
popd